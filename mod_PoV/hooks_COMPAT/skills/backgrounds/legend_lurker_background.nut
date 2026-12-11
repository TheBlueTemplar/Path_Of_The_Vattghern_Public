::TLW.HooksMod.hook("scripts/skills/backgrounds/legend_lurker_background", function(q)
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
			::Const.Perks.ShortbowClassTree,
		]);
	}
	
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push(
			{
				id = 13,
				type = "text",
				icon = "ui/icons/pov_melee_ranged_skill.png",
				text = "Ranged skill and Damage increased by [color=" + this.Const.UI.Color.PositiveValue + "]10%[/color]."
			}
		);
		ret.push(
			{
				id = 13,
				type = "text",
				icon = "ui/icons/bravery.png",
				text = "Increased [color=" + this.Const.UI.Color.PositiveValue + "]resistance[/color] to morale changes."
			}
		);
		return ret;
	}

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		_properties.RangedSkillMult *= 1.05;
		_properties.RangedDamageMult *= 1.05;
		_properties.MoraleEffectMult *= 0.75;
	}
})
