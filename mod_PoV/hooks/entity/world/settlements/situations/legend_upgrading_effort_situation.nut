::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/legend_upgrading_effort_situation", function(q)
{
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		if(::TLW.PovSituation)
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "After some time, the settlement will gain a level"
			});
		}
		return ret;
	}
});