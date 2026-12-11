::TLW.HooksMod.hook("scripts/skills/backgrounds/legend_ironmonger_background", function(q)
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
			::Const.Perks.HammerClassTree,
		]);
	}
	
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push(
			{
				id = 13,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = "Fatigue cost of using hammers reduced by [color=" + this.Const.UI.Color.PositiveValue + "]10%[/color]."
			}
		);
		return ret;
	}

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		local actor = this.getContainer().getActor();
		local item = actor.getMainhandItem();
		if (actor != null && item != null && item.isItemType(this.Const.Items.ItemType.Weapon) && item.isWeaponType(this.Const.Items.WeaponType.Hammer))
		{			
			local skills = actor.getSkills().getAllSkillsOfType(this.Const.SkillType.Active);
			foreach (skill in skills)
			{
				if (skill.isAttack() && skill.isRanged())
				{
					skill.m.FatigueCost *= 0.90;
				}
			}
		} 
	}
})
