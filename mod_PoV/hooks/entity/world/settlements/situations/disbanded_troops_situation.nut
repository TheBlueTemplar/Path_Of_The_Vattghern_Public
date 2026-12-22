::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/disbanded_troops_situation", function(q)
{
	q.onUpdateDraftList = @(__original) function (_draftList)
	{
		local first = _draftList.len();
		__original(_draftList);
		local background = ::Legends.Background.LegendManAtArms;
		local added = 0;
		for (local i = first; i < _draftList.len(); ++i)
		{
			if (_draftList[i] == background) ++added;
		}
		if (added < 3) ::Legends.Array.extend(_draftList, background, 3 - added);
	};
});
