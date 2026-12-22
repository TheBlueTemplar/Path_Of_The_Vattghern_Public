local pricingItem = null;
local indexedBlueprints = null;
local blueprintCount = -1;
local beastCraftables = {};

local function isBeastCraftable(_id)
{
	if (!("Crafting" in ::World) || ::World.Crafting == null) return false;
	local blueprints = ::World.Crafting.m.Blueprints;
	if (blueprints != indexedBlueprints || blueprints.len() != blueprintCount)
	{
		indexedBlueprints = blueprints;
		blueprintCount = blueprints.len();
		beastCraftables = {};
		local parts = ::TLW.FactionTraits.BeastParts;
		foreach (recipe in blueprints)
		{
			if (recipe == null || recipe.m.PreviewCraftable == null) continue;
			foreach (component in recipe.m.PreviewComponents)
			{
				if (component.Instance == null || !(component.Instance.getID() in parts)) continue;
				beastCraftables[recipe.m.PreviewCraftable.getID()] <- true;
				break;
			}
		}
	}
	return _id in beastCraftables;
}

local function isBlackMarket(_town)
{
	local screen = ::World.State.getTownScreen();
	if (screen == null || !screen.isVisible()) return false;
	local dialog = screen.getShopDialogModule();
	if (screen.m.LastActiveModule != dialog) return false;
	local shop = dialog.getShop();
	return !::MSU.isNull(shop) && shop.getID() == "building.blackmarket" && shop.getSettlement().getID() == _town.getID();
}

local function getMarketRate(_town, _buying)
{
	local config = ::TLW.FactionTraits;
	local types = ::Const.Items.ItemType;
	local food = pricingItem.isItemType(types.Food);
	local rate = food && _town.hasSituation("situation.pov_pirates") ? (_buying ? 1.30 : 0.70) : 1.0;
	local crisisRates = ::TLW.CrisisEconomy.getRates();
	rate *= _buying ? crisisRates.Buy : crisisRates.Sell;
	local owner = _town.getOwner();
	if (::MSU.isNull(owner)) return rate;
	local traits = ::Const.FactionTrait;
	local sheriff = owner.hasTrait(traits.Sheriff);
	local marauder = owner.hasTrait(traits.Marauder);
	if (sheriff || marauder)
		rate *= config.moralPriceRate(owner, ::World.Assets.getMoralReputation(), _buying);
	if (sheriff && isBlackMarket(_town)) rate *= _buying ? 1.15 : 0.85;
	if (owner.hasTrait(traits.ManOfThePeople) && food)
		rate *= 0.90;

	if (owner.hasTrait(traits.Collector))
	{
		local id = pricingItem.getID();
		if (pricingItem.isItemType(types.Named)) rate *= 1.10;
		if (_buying)
		{
			if (id in config.BeastParts) rate *= 1.40;
		}
		else if (id in config.BeastParts
			|| (pricingItem.isItemType(types.Loot) && !pricingItem.isItemType(types.Quest | types.Legendary))
			|| isBeastCraftable(id))
		{
			rate *= 1.15;
		}
	}
	return rate;
}

local function getItemPrice(_item, _original)
{
	if (pricingItem == _item || ::TLW.FactionTraits.currentTown() == null) return _original.call(_item);
	local previousItem = pricingItem;
	pricingItem = _item;
	try
	{
		local price = _original.call(_item);
		pricingItem = previousItem;
		return price;
	}
	catch (error)
	{
		pricingItem = previousItem;
		throw error;
	}
}

::TLW.HooksMod.hookTree("scripts/items/item", function(q)
{
	q.getBuyPrice = @(__original) function ()
	{
		return getItemPrice(this, __original);
	};

	q.getSellPrice = @(__original) function ()
	{
		return getItemPrice(this, __original);
	};
});

::TLW.HooksMod.hook("scripts/entity/world/settlement", function(q)
{
	q.getBuyPriceMult = @(__original) function ()
	{
		local rate = __original();
		return pricingItem == null ? rate : rate * getMarketRate(this, true);
	};

	q.getSellPriceMult = @(__original) function ()
	{
		local rate = __original();
		return pricingItem == null ? rate : rate * getMarketRate(this, false);
	};
});
