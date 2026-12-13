::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/bread_and_games_situation", function(q)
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
				text = "Increased Rewards for Arena Fights"
			});
		}
		return ret;
	}
});