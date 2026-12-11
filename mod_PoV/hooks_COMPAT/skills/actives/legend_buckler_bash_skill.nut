::TLW.HooksMod.hook("scripts/skills/actives/legend_buckler_bash_skill", function (q)
{
	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill != this)
		{
			return;
		}

		if (this.getContainer().hasPerk(::Legends.Perk.ShieldBash))
		{
			local shieldBonus = ::TLW.getShieldBashDurabilityBonus(this.getItem());
			_properties.DamageRegularMin += shieldBonus;
			_properties.DamageRegularMax += shieldBonus;
			_properties.DamageArmorMult = 1.15;
			_properties.DamageDirectAdd -= 0.05;
			_properties.DamageTotalMult *= 1.10 / 1.25;
		}

		if (_properties.IsSpecializedInShields)
		{
			_properties.DamageTotalMult *= 1.10;
		}
	};

	// Ambidextrous handles the follow-up so the buckler cannot schedule another one.
	q.onAnySkillExecuted = @() function (_skill, _targetTile, _targetEntity, _forFree) {};
});
