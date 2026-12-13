::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/mine_cavein_situation", function(q)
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
				text = "Copper and Gems won\'t be available for sale"
			});
		}
		return ret;
	}

});