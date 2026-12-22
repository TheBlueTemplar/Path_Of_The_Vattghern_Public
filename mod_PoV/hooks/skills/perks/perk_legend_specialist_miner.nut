::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_specialist_miner", function (q) {

	q.m.BonusMelee = 10;
	q.m.BonusDamage = 10;

	q.create = @(__original) function () {
		__original();

		this.m.IconMini = "pov_perk_spec_pickaxe_mini";
		this.m.Icon = "ui/perks/pov_perk_spec_pickaxe.png";
		this.m.IconDisabled = "ui/perks/pov_perk_spec_pickaxe_bw.png";
	}

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties) {
		//__original(_skill, _targetEntity, _properties);
		this.legend_specialist_abstract.onAnySkillUsed(_skill, _targetEntity, _properties);
		if (this.onAnySkillUsedSpecialistChecks(_skill)) {
			local item = _skill.getItem();
			_properties.DamageMinimum = this.Math.max(_properties.DamageMinimum, this.calculateSpecialistBonus(10, item));
			if (_skill.isAttack() && this.hasSpecialistWeapon(item))
			{
				_properties.PovStonebreakerBlockBypass <- 0.30;
			}
		}
	}

	q.specialistWeaponTooltip = @(__original) function (_item, _isRanged)
	{
		local tooltip = __original(_item, _isRanged);
		if (this.hasSpecialistWeapon(_item))
		{
			tooltip.push({
				id = 8,
				type = "text",
				icon = "ui/icons/block.png",
				text = "Stonebreaker ignores [color=%positive%]30%[/color] of the target's Block"
			});
		}
		return tooltip;
	}

});
