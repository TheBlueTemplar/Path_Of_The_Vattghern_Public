::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/cultist_procession_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.RecruitsMult *= 1.10;
	};

	q.onUpdateDraftList = @(__original) function (_draftList)
	{
		__original(_draftList);
		::Legends.Array.extend(_draftList, "pov_mutant_background", 2);
	};
});
