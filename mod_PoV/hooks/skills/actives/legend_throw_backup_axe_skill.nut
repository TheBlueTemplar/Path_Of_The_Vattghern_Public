::TLW.HooksMod.hook("scripts/skills/actives/legend_throw_backup_axe_skill", function (q) {

	q.create = @(__original) function ()
	{
		__original();
		this.m.HitChanceBonus -= 5;
	}

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill == this)
		{
			_properties.DamageTotalMult *= 1.15;
		}
	}

});
