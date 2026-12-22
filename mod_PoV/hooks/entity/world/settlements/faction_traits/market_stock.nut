local function newShopItem(_script)
{
	if (_script.find("armor/") == 0) return ::Legends.Items.pickArmor([[1, _script.slice(6)]]);
	if (_script.find("helmets/") == 0) return ::Legends.Items.pickHelmet([[1, _script.slice(8)]]);
	local replacements = ::Legends.Buildings.Replacement;
	if (_script in replacements) _script = replacements[_script];
	return ::new("scripts/items/" + _script);
}

local function addItem(_building, _stash, _item, _priceMult)
{
	_item.setPriceMult(_priceMult);
	_item.setOriginSettlement(_building.getSettlement());
	_stash.add(_item);
}

local function addCollectorStock(_building, _stash, _priceMult)
{
	local config = ::TLW.FactionTraits;
	local town = _building.getSettlement();
	local rates = town.isMilitary() ? config.CollectorMilitaryStock : config.CollectorCivilStock;
	local tier = ::Math.max(1, ::Math.min(3, town.getSize()));
	if (::Math.rand(1, 100) <= rates[tier - 1])
	{
		local parts = [];
		foreach (part in config.BeastParts)
			for (local i = 0; i < part[0]; ++i) parts.push(part[1]);

		addItem(_building, _stash, newShopItem(parts[::Math.rand(0, parts.len() - 1)]), _priceMult);
	}

	if (::Math.rand(1, 100) <= config.CollectorNamedChance)
	{
		local items = ::Const.Items;
		local pool = clone items.NamedMeleeWeapons;
		pool.extend(items.NamedRangedWeapons);
		pool.extend(items.NamedShields);
		pool.extend(items.NamedArmors);
		pool.extend(items.NamedHelmets);
		if (town.isSouthern())
		{
			pool.extend(items.NamedSouthernWeapons);
			pool.extend(items.NamedSouthernShields);
		}

		while (pool.len() > 0)
		{
			local item = newShopItem(pool.remove(::Math.rand(0, pool.len() - 1)));
			if (item == null || item.isItemType(items.ItemType.Accessory | items.ItemType.Quest) || item.isItemType(items.ItemType.Legendary)
				|| !item.isItemType(items.ItemType.Named)) continue;

			addItem(_building, _stash, item, _priceMult * 2.0);
			break;
		}
	}
}

local function addDamagedGear(_building, _stash, _priceMult, _scripts, _valueCap, _armorCap)
{
	local types = ::Const.Items.ItemType;
	local pool = clone _scripts;
	while (pool.len() > 0)
	{
		local item = newShopItem(pool.remove(::Math.rand(0, pool.len() - 1)));
		if (item == null || (item.isItemType(types.Named) || item.isItemType(types.Legendary) || item.isItemType(types.Quest))) continue;

		local maxCondition = item.getConditionMax();
		if (_armorCap > 0) maxCondition = ::Math.max(maxCondition, item.getArmorMax());
		local value = "getRawValue" in item ? item.getRawValue() : item.getValue();
		if (value <= 0 || value > _valueCap || maxCondition <= 1 || (_armorCap > 0 && maxCondition > _armorCap))
			continue;

		local condition = ::Math.max(1, ::Math.rand((maxCondition * 0.4).tointeger(), (maxCondition * 0.9).tointeger()));
		item.setCondition(condition);
		addItem(_building, _stash, item, _priceMult);
		return;
	}
}

local function addMarauderStock(_building, _stash, _priceMult)
{
	local config = ::TLW.FactionTraits;
	for (local i = 0; i < 4; ++i)
	{
		if (::Math.rand(1, 100) <= 25)
			addDamagedGear(_building, _stash, _priceMult, config.MarauderWeapons, config.MarauderWeaponValue, 0);
		if (::Math.rand(1, 100) <= 25)
			addDamagedGear(_building, _stash, _priceMult, config.MarauderArmor, config.MarauderArmorValue, config.MarauderArmorDurability);
		if (::Math.rand(1, 100) <= 10)
		{
			local pool = config.MarauderValuables;
			local item = newShopItem(pool[::Math.rand(0, pool.len() - 1)]);
			if (item.isItemType(::Const.Items.ItemType.Loot)) addItem(_building, _stash, item, _priceMult);
		}
	}
}

::TLW.HooksMod.hook("scripts/entity/world/settlements/buildings/building", function(q)
{
	q.fillStash = @(__original) function (_list, _stash, _priceMult, _allowDamaged = false)
	{
		local town = this.getSettlement();
		local owner = town.getOwner();
		if (::MSU.isNull(owner)) return __original(_list, _stash, _priceMult, _allowDamaged);

		local traits = ::Const.FactionTrait;
		local warmonger = owner.hasTrait(traits.Warmonger);
		local peoples = owner.hasTrait(traits.ManOfThePeople);
		local mods = town.getModifiers();
		local oldFood = mods.FoodRarityMult;
		local oldStock = mods.RarityMult;
		if (warmonger)
		{
			mods.FoodRarityMult *= 0.80;
		}
		if (peoples) mods.FoodRarityMult *= 1.10;
		if (owner.hasTrait(traits.Tyrant)) mods.RarityMult *= 0.85;

		local result;
		try
		{
			result = __original(_list, _stash, _priceMult, _allowDamaged);
		}
		catch (error)
		{
			mods.FoodRarityMult = oldFood;
			mods.RarityMult = oldStock;
			throw error;
		}
		mods.FoodRarityMult = oldFood;
		mods.RarityMult = oldStock;

		if (warmonger)
		{
			foreach (item in clone _stash.getItems())
			{
				if (item == null) continue;
				local id = item.getID();
				if ((id == "supplies.ammo" || id == "supplies.legend_ammo_small" || item.isItemType(::Const.Items.ItemType.Ammo)
					|| ::Legends.Buildings.Medicine.find(id) != null)
					&& ::Math.rand(1, 100) <= 20) _stash.remove(item);
			}
		}

		if (this.getID() == "building.marketplace")
		{
			if (owner.hasTrait(traits.Collector)) addCollectorStock(this, _stash, _priceMult);
			if (owner.hasTrait(traits.Marauder)) addMarauderStock(this, _stash, _priceMult);
			_stash.sort();
		}
		return result;
	};
});
