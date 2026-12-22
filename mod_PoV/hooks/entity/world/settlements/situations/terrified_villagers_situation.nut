::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/terrified_villagers_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.BuyPriceMult *= 1.30 / 1.25;
		_modifiers.SellPriceMult *= 0.80 / 0.75;
	};
});
