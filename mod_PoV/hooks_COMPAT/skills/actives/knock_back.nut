::TLW.getShieldBashDurabilityBonus <- function (_shield)
{
	return _shield == null ? 0 : ::Math.min(20, ::Math.floor(_shield.m.ConditionMax * 0.15));
};

::TLW.HooksMod.hook("scripts/skills/actives/knock_back", function (q)
{
	q.getTooltip = @(__original) function ()
	{
		local tooltip = __original();
		foreach (entry in tooltip)
		{
			if (entry.id == 8 && entry.icon == "ui/icons/damage_dealt.png")
			{
				entry.text = ::MSU.String.replace(entry.text, "50%", "25%");
			}
		}
		return tooltip;
	};

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill != this)
		{
			return;
		}

		local isRooted = !::Legends.S.isEntityNullOrDead(_targetEntity) && _targetEntity.getCurrentProperties().IsRooted;
		if (isRooted)
		{
			_properties.DamageTotalMult /= 1.5;
		}

		if (this.getContainer().hasPerk(::Legends.Perk.ShieldBash))
		{
			local shieldBonus = ::TLW.getShieldBashDurabilityBonus(this.getItem());
			_properties.DamageRegularMin += shieldBonus;
			_properties.DamageRegularMax += shieldBonus;
			_properties.DamageArmorMult = 1.15;
			_properties.DamageDirectAdd -= 0.05;

			// Replace the flat addition from Legends with the perk multiplier.
			_properties.DamageTotalMult = (_properties.DamageTotalMult - 1.25) * 1.10;
		}

		if (isRooted)
		{
			_properties.DamageTotalMult *= 1.25;
		}

		if (_properties.IsSpecializedInShields)
		{
			_properties.DamageTotalMult *= 1.10;
		}
	};
});
