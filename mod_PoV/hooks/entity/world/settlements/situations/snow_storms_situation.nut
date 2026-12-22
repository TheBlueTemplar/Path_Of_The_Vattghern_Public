::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/snow_storms_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.MedicalRarityMult *= 0.70;
		_modifiers.MedicalPriceMult *= 1.15;
	};
});
