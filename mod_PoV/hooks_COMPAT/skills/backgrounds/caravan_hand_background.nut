::TLW.HooksMod.hook("scripts/skills/backgrounds/caravan_hand_background", function(q)
{
	q.create = @(__original) function()
	{
		__original();
		if (this.m.PerkTreeDynamic != null)
		{
			this.m.PerkTreeDynamic = clone this.m.PerkTreeDynamic;
			this.m.PerkTreeDynamic.Class = clone this.m.PerkTreeDynamic.Class;
		}
		this.m.PerkTreeDynamic.Class.extend([
			::Const.Perks.ClubClassTree,
		]);
	}
	
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push(
			{
				id = 11,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = "The fatigue and initiative penalty from wearing armor is decreased by [color=" + this.Const.UI.Color.NegativeValue + "]7%[/color]."
			}
		);
		return ret;
	}

	getPenalty <- function()
	{
		local actor = this.getContainer().getActor();

		local bodyitem = actor.getBodyItem();

		if (bodyitem == null)
		{
			return 0;
		}
		local totalPen = actor.getItems().getStaminaModifier([
			::Const.ItemSlot.Body,
			::Const.ItemSlot.Head
		]);
		local penalty = totalPen * 0.07;
		return -1 * penalty; // well its a bonus here DUH
	}

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		_properties.Stamina += this.getPenalty();
		_properties.Initiative += this.getPenalty();
	}
})
