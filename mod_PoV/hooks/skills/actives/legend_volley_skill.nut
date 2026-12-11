local shotDamagePercent = 38;

::TLW.HooksMod.hook("scripts/skills/actives/legend_volley_skill", function (q)
{
	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill == this)
		{
			// Replace Legends' one-third multiplier and keep the other Volley modifiers.
			_properties.DamageTotalMult *= (shotDamagePercent / 100.0) / 0.33333334;
		}
	};

	q.getTooltip = @(__original) function ()
	{
		local tooltip = __original();
		foreach (row in tooltip)
		{
			if (row.id != 7 || !("icon" in row) || row.icon != "ui/icons/special.png") continue;

			row.text = "Fires three shots. Each shot deals [color=" + ::Const.UI.Color.PositiveValue + "]" + shotDamagePercent + "%[/color] of the weapon's damage";
			break;
		}
		return tooltip;
	};
});
