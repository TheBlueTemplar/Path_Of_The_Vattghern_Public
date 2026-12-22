local function scaleWork( _modifiers, _rate )
{
	_modifiers.Craft *= _rate;
	foreach (contribution in _modifiers.Modifiers)
	{
		contribution[0] *= _rate;
	}
	return _modifiers;
}

local function hookActivity( _building, _rateKey )
{
	::TLW.HooksMod.hook("scripts/entity/world/camp/buildings/" + _building, function(q)
	{
		q.getModifiers = @(__original) function ()
		{
			local rate = ::Const.Difficulty[_rateKey][::World.Assets.getEconomicDifficulty()];
			return scaleWork(__original(), rate);
		};
	});
}

hookActivity("crafting_building", "CampCraftingMult");
hookActivity("enchanter_building", "CampEnchantingMult");
hookActivity("fletcher_building", "CampFletchingMult");
hookActivity("gatherer_building", "CampGatheringMult");

local function getSalvagingRate()
{
	return ::Const.Difficulty.CampSalvagingMult[::World.Assets.getEconomicDifficulty()];
}

::TLW.HooksMod.hook("scripts/entity/world/camp/buildings/workshop_building", function(q)
{
	q.getModifiers = @(__original) function ()
	{
		local rate = getSalvagingRate();
		local modifiers = scaleWork(__original(), rate);
		modifiers.Consumption *= rate;
		return modifiers;
	};

	q.getConversionRate = @() function ()
	{
		return ::Math.round(100.0 / this.getModifiers().Consumption) / 100.0;
	};
});

local getItemSalvageToolsRecovered = ::Legends.Inventory.getItemSalvageToolsRecovered;
::Legends.Inventory.getItemSalvageToolsRecovered = function ( _item )
{
	return getItemSalvageToolsRecovered(_item) * getSalvagingRate();
};
