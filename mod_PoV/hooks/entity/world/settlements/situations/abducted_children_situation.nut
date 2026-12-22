::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/abducted_children_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.BuyPriceMult *= 1.15 / 1.25;
		_modifiers.SellPriceMult *= 0.85 / 0.75;
	};
});
