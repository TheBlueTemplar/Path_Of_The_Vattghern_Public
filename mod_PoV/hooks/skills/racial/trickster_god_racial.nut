::TLW.HooksMod.hook("scripts/skills/racial/trickster_god_racial", function (q)
{
	q.onBeforeDamageReceived = @(__original) function (_attacker, _skill, _hitInfo, _properties)
	{
		__original(_attacker, _skill, _hitInfo, _properties);
		if (this.getContainer().getActor().getType() == ::Const.EntityType.TricksterGod
			&& (_hitInfo.DamageType == ::Const.Damage.DamageType.Burning || _hitInfo.Injuries == ::Const.Injury.Burning))
		{
			_properties.DamageReceivedTotalMult *= 1.40;
		}
	};
});
