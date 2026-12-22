::TLW.HooksMod.hook("scripts/skills/backgrounds/legend_man_at_arms_background", function(q)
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
			::Const.Perks.MilitiaClassTree,
		]);
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push(
			{
				id = 13,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "Damage done using spears increased by [color=" + this.Const.UI.Color.PositiveValue + "]8%[/color]."
			}
		);
		ret.push({
			id = 14,
			type = "text",
			icon = "ui/icons/block.png",
			text = "[color=%positive%]+2[/color] Block."
		});
		return ret;
	}

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		_properties.Block += 2;
	}

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		local item = _skill.getItem();
		if (item != null)
		{
			if (_skill.isAttack() && item.isItemType(this.Const.Items.ItemType.Weapon) && item.isWeaponType(this.Const.Items.WeaponType.Spear))
			{
				_properties.DamageTotalMult *= 1.08;
			}
		}	
	}
})
