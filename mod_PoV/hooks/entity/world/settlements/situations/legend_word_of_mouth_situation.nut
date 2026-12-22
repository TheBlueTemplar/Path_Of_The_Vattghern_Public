::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/legend_word_of_mouth_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.RecruitsMult *= 1.25 / 1.50;
		_modifiers.MedicalPriceMult *= 0.90;
	};
});
