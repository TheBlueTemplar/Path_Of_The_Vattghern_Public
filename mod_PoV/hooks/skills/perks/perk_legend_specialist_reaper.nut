::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_specialist_reaper", function (q) {

	q.m.SpecialistWeaponIds.extend([
		"weapon.legend_military_warscythe",
		"weapon.legend_broad_warscythe",
		"weapon.legend_honed_warscythe",
		"weapon.legend_named_military_warscythe",
	]);
	q.m.BonusMelee = 15;
	q.m.BonusDamage = 15;

	q.hasBonus = @(__original) function (_item) {
		return this.hasSpecialistWeapon(_item);
	}

	q.create = @(__original) function () {
		__original();

		this.m.IconMini = "pov_perk_spec_scythe_mini";
		this.m.Icon = "ui/perks/pov_perk_spec_scythe.png";
		this.m.IconDisabled = "ui/perks/pov_perk_spec_scythe_bw.png";
	}

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties) {
		//__original(_skill, _targetEntity, _properties);
		this.legend_specialist_abstract.onAnySkillUsed(_skill, _targetEntity, _properties);
		if (this.onAnySkillUsedSpecialistChecks(_skill)) {
			_properties.DamageArmorMult += 0.01
				* this.calculateSpecialistBonus(20, _skill.getItem());
			_properties.DamageDirectMult += 0.01
				* this.calculateSpecialistBonus(10, _skill.getItem());

			if (_skill.isAttack() && _skill.isAOE())
			{
				_properties.MeleeSkill += 10;
				_skill.m.HitChanceBonus += 10;
				_properties.DamageTotalMult *= 1.10;
			}
		}
	}

	q.onUpdate = @(__original) function (_properties) {
		__original(_properties);
		local item = this.getContainer().getActor().getMainhandItem();
		if (item != null && this.hasSpecialistWeapon(item))
		{
			_properties.Threat += 5;
		}
	}
});
