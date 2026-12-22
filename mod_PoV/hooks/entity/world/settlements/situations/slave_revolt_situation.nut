::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/slave_revolt_situation", function(q)
{
	q.onUpdateDraftList = @(__original) function (_draftList)
	{
		__original(_draftList);
		_draftList.push(::Legends.Background.LegendGladiatorPrizefighter);
	};

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		if(::TLW.PovSituation)
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Slaves removed from recruit pool"
			});
		}
		return ret;
	}

});