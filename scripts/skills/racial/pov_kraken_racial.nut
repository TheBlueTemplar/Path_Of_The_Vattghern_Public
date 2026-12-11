this.pov_kraken_racial <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "racial.pov_kraken";
		this.m.Name = "";
		this.m.Type = this.Const.SkillType.Racial;
		this.m.Order = this.Const.SkillOrder.Last;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = true;
	}

	function onBeforeDamageReceived(_attacker, _skill, _hitInfo, _properties)
	{
		// Fire tiles and PoV's Burning effect use the injury list without setting the damage type.
		if (_hitInfo.DamageType == ::Const.Damage.DamageType.Burning || _hitInfo.Injuries == ::Const.Injury.Burning)
		{
			_properties.DamageReceivedTotalMult *= 0.50;
		}
	}
});
