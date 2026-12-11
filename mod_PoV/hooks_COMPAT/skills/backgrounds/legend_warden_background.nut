::TLW.HooksMod.hook("scripts/skills/backgrounds/legend_warden_background", function (q)
{
	q.getTooltip = @(__original) function ()
	{
		local ret = __original();
		ret.push({
			id = 13,
			type = "text",
			icon = "ui/icons/ranged_skill.png",
			text = "Ranged weapon attacks deal [color=" + this.Const.UI.Color.PositiveValue + "]10%[/color] more damage."
		});
		return ret;
	};

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		local item = _skill.getItem();
		if (item != null && _skill.isAttack() && _skill.isRanged() && item.isItemType(this.Const.Items.ItemType.Weapon))
		{
			_properties.DamageTotalMult *= 1.10;
		}
	};
});
