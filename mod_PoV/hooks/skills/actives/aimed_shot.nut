::TLW.HooksMod.hook("scripts/skills/actives/aimed_shot", function (q)
{
	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill == this && this.getID() == ::Legends.Actives.getID(::Legends.Active.AimedShot))
		{
			_properties.DamageRegularMult *= 1.15;
		}
	};

	q.getTooltip = @(__original) function ()
	{
		local tooltip = __original();
		if (this.getID() == ::Legends.Actives.getID(::Legends.Active.AimedShot))
		{
			tooltip.push({
				id = 10,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "Deals [color=" + ::Const.UI.Color.PositiveValue + "]15%[/color] more regular damage"
			});
		}
		return tooltip;
	};
});
