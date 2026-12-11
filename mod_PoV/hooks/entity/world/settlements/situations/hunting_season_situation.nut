::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/hunting_season_situation", function(q) 
{
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		if(::TLW.PovSituation)
		{

			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/pov_situation_food.png",
				text = "Food Value reduced by [color=" + this.Const.UI.Color.PositiveValue + "]50%[/color]"
			});
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/pov_situation_food.png",
				text = "Food Availability increased by [color=" + this.Const.UI.Color.PositiveValue + "]100%[/color]"
			});
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/pov_situation_person.png",
				text = "The following backgrounds are added to the recruit pool: [color=" + this.Const.UI.Color.povPerkDarkOrange + "]Poachers, Hunters, Taxidermists, Houndmasters, Butchers, Master Archers[/color]"
			});
		}	
		if (::TLW.PovSituation)
		{
			return ::TLW.SituationTooltip.removeOldDynamicLines(::TLW.SituationTooltip.removeLegendsRows(ret));
		}
		return ret;
	}

});