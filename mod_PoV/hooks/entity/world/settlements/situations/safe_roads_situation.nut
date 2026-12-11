::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/safe_roads_situation", function(q) 
{
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		if(::TLW.PovSituation)
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/pov_situation_money.png",
				text = "Buying Prices increased by [color=" + this.Const.UI.Color.NegativeValue + "]10%[/color]"
			});
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/pov_situation_money.png",
				text = "Selling Prices increased by [color=" + this.Const.UI.Color.PositiveValue + "]10%[/color]"
			});
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/pov_situation_bag.png",
				text = "Available Items for sale increased by [color=" + this.Const.UI.Color.NegativeValue + "]10%[/color]"
			});
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/pov_situation_person.png",
				text = "The following backgrounds are added to the recruit pool: [color=" + this.Const.UI.Color.povPerkDarkOrange + "]Cripples, Gravediggers, Beggars, Deserters, Militia[/color]"
			});
			if (this.World.Assets.getOrigin().getID() == "scenario.legends_crusader")
			{
				ret.push({
					id = 8,
					type = "text",
					icon = "ui/icons/pov_situation_person.png",
					text = "Additional Possible Recruits (Crusader Scenario): [color=" + this.Const.UI.Color.povPerkDarkOrange + "]Pilgrims[/color]"
				});
			}
			if (this.World.Assets.getOrigin().getID() == "scenario.militia")
			{
				ret.push({
					id = 8,
					type = "text",
					icon = "ui/icons/pov_situation_person.png",
					text = "Additional Possible Recruits (Militia Scenario): [color=" + this.Const.UI.Color.povPerkDarkOrange + "]Men at Arms, Leech Peddlers[/color]"
				});
			}
		}	
		if (::TLW.PovSituation)
		{
			return ::TLW.SituationTooltip.removeOldDynamicLines(::TLW.SituationTooltip.removeLegendsRows(ret));
		}
		return ret;
	}

});