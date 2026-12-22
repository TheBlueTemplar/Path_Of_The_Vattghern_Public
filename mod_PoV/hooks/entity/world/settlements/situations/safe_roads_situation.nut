::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/safe_roads_situation", function(q)
{
	q.onUpdateDraftList = @(__original) function (_draftList)
	{
		__original(_draftList);
		::Legends.Array.extend(_draftList, "pov_caravan_guard_background", 3);
	};
});
