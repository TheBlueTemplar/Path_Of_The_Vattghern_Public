::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/witch_burnings_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.RecruitsMult *= 0.85;
		_modifiers.RarityMult *= 1.10;
	};
});
