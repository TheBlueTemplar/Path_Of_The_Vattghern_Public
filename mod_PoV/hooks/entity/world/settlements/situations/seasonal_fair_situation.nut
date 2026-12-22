::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/seasonal_fair_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.PriceMult *= 1.20 / 1.25;
	};

	q.onUpdateDraftList = @(__original) function (_draftList)
	{
		__original(_draftList);
		::Legends.Array.extend(_draftList, "pov_caravan_guard_background", 3);
	};
});
