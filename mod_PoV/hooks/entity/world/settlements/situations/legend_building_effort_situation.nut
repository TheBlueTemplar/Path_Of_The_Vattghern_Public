::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/legend_building_effort_situation", function(q)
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
				text = "After some time, a new settlement location will be constructed on the map"
			});
		}
		return ret;
	}
});