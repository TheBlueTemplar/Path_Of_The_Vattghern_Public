::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/unhold_attacks_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.FoodRarityMult *= 0.50;
		_modifiers.FoodPriceMult *= 1.30;
	};
});
