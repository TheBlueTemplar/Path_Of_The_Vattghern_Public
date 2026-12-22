::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/sickness_situation", function(q)
{
	q.onUpdateDraftList = @(__original) function (_draftList)
	{
		__original(_draftList);
		::Legends.Array.extend(_draftList, "pov_mutant_background", 3);
	};
});
