::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_pugilist", function (q)
{
	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.HandToHand))
		{
			_properties.DamageTotalMult *= 1.40 / 1.25;
		}
	};
});
