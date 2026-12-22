this.pov_armor_changes_special <- this.inherit("scripts/skills/skill", {
	m = {},

	function create()
	{
		this.m.ID = "special.pov_armor_changes_special";
		this.m.Name = "Armor Protection";
		this.m.Description = "Current armor reduces the armor penetrating damage to that location. Attacks that inherently ignore all armor normally bypass this protection. Every 100 combined current armor grants +1 Block, up to +10. Sets with more than 250 combined maximum armor hinder the wearer once they lose 15% of their armor.";
		this.m.Icon = "skills/pov_armor_global.png"; // dunno why I made an icon (cause I needed it LOL)
		this.m.IconMini = "";
		this.m.Type = this.Const.SkillType.StatusEffect | this.Const.SkillType.Special;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = false;
		this.m.IsHidden = false;
	}

	function getArmorState( _properties )
	{
		local head = this.Const.BodyPart.Head;
		local body = this.Const.BodyPart.Body;
		local headCurrent = this.Math.floor(_properties.Armor[head] * _properties.ArmorMult[head]);
		local bodyCurrent = this.Math.floor(_properties.Armor[body] * _properties.ArmorMult[body]);
		local headMax = this.Math.floor(_properties.ArmorMax[head] * _properties.ArmorMult[head]);
		local bodyMax = this.Math.floor(_properties.ArmorMax[body] * _properties.ArmorMult[body]);

		return {
			Head = headCurrent,
			Body = bodyCurrent,
			HeadMax = headMax,
			BodyMax = bodyMax,
			Current = headCurrent + bodyCurrent,
			Max = headMax + bodyMax
		};
	}

	function getArmorBlock( _armor )
	{
		return this.Math.min(10, this.Math.max(0, this.Math.floor(_armor.Current / 100.0)));
	}

	function getArmorLoss( _armor, _isPlayer )
	{
		if (_armor.Max <= 250 || (_armor.Max - _armor.Current) * 100 < _armor.Max * 15)
		{
			return 0.0;
		}

		local lostFraction = (_armor.Max - _armor.Current) / (1.0 * _armor.Max);
		local progress = this.Math.minf(1.0, this.Math.maxf(0.0, (lostFraction - 0.15) / 0.85));
		local armorScale = this.Math.minf(1.0, (_armor.Max - 250.0) / 750.0);
		local maxPenalty = 0.15 + 0.20 * armorScale;
		return (0.05 + (maxPenalty - 0.05) * progress) * (_isPlayer ? 0.85 : 1.0);
	}

	function getArmorReduction( _armor, _bodyPart, _isPlayer )
	{
		// 500 armor reaches the cap. Non-player actors keep their existing relative advantage.
		local playerCap = _bodyPart == this.Const.BodyPart.Head ? 0.25 : 0.30;
		local armor = this.Math.minf(500.0, this.Math.maxf(0.0, _armor));
		local fraction = log(1.0 + armor / 175.0) / log(1.0 + 500.0 / 175.0);
		return fraction * (_isPlayer ? playerCap : playerCap / 0.80);
	}

	function getTooltip()
	{
		local actor = this.getContainer().getActor();
		local armor = this.getArmorState(actor.getCurrentProperties());
		local isPlayer = actor.isPlayerControlled();
		local headProtection = format("%.1f", 100.0 * this.getArmorReduction(armor.Head, this.Const.BodyPart.Head, isPlayer));
		local bodyProtection = format("%.1f", 100.0 * this.getArmorReduction(armor.Body, this.Const.BodyPart.Body, isPlayer));
		local penalty = this.getArmorLoss(armor, isPlayer);

		return [
			{ id = 1, type = "title", text = this.getName() },
			{ id = 2, type = "description", text = this.getDescription() },
			{
				id = 11,
				type = "text",
				icon = "ui/icons/direct_damage.png",
				text = "Head armor " + armor.Head + "/" + armor.HeadMax + " provides [color=%positive%]" + headProtection + "%[/color] protection. Body armor " + armor.Body + "/" + armor.BodyMax + " provides [color=%positive%]" + bodyProtection + "%[/color] protection."
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/block.png",
				text = "Combined armor " + armor.Current + "/" + armor.Max + " grants [color=%positive%]+" + this.getArmorBlock(armor) + "[/color] Block."
			},
			{
				id = 13,
				type = "text",
				icon = "ui/icons/armor_body.png",
				text = penalty > 0.0
					? format("[color=%%negative%%]-%.1f%%[/color] Melee and Ranged Defense, [color=%%negative%%]+%.1f%%[/color] Fatigue costs and Fatigue gained from attacks.", penalty * 100.0, penalty * 100.0)
					: "No wear penalty."
			}
		];
	}

	function onAfterUpdate( _properties )
	{
		// Read the rebuilt armor totals after equipment and other skills have contributed.
		local armor = this.getArmorState(_properties);
		local penalty = this.getArmorLoss(armor, this.getContainer().getActor().isPlayerControlled());
		_properties.MeleeDefenseMult *= 1.0 - penalty;
		_properties.RangedDefenseMult *= 1.0 - penalty;
		_properties.FatigueEffectMult *= 1.0 + penalty;
		_properties.Block += this.getArmorBlock(armor);

		this.m.IsHidden = !::TLW.PovShowArmor || armor.Max <= 0;
		this.m.Icon = "skills/pov_armor_global.png";
		local condition = "Light";

		if (armor.Max > 250)
		{
			local remaining = armor.Current / (1.0 * armor.Max);
			if (armor.Current >= armor.Max)
			{
				condition = "Untouched";
			}
			else if (penalty == 0.0)
			{
				condition = "Good";
			}
			else if (remaining >= 0.70)
			{
				condition = "Scratched";
			}
			else if (remaining >= 0.50)
			{
				condition = "Damaged";
			}
			else if (remaining >= 0.25)
			{
				condition = "Heavily Damaged";
				this.m.Icon = "skills/pov_armor_danger_global.png";
			}
			else if (remaining >= 0.10)
			{
				condition = "Collapsing";
				this.m.Icon = "skills/pov_armor_danger_global.png";
			}
			else
			{
				condition = "Ruined";
				this.m.Icon = "skills/pov_armor_ruined_global.png";
			}
		}

		this.m.Name = "Armor Protection (" + condition + ")";
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		local part = _hitInfo.BodyPart;
		if (part != this.Const.BodyPart.Head && part != this.Const.BodyPart.Body)
		{
			return;
		}

		local fullyDirect = _hitInfo.DamageDirect >= 1.0;
		if (fullyDirect && (_skill == null || !_skill.isAttack()))
		{
			return;
		}

		// The skill's base value excludes bonuses already folded into the hit's penetration.
		if (fullyDirect && _skill.getDirectDamage() >= 1.0 && !("PovResistedByArmor" in _skill.m && _skill.m.PovResistedByArmor))
		{
			return;
		}

		local actor = this.getContainer().getActor();
		local multiplier = 1.0 - this.getArmorReduction(actor.getArmor(part), part, actor.isPlayerControlled());

		if (fullyDirect)
		{
			// The engine reallocates a reduced direct portion as regular damage on fully direct hits.
			_properties.DamageReceivedTotalMult *= multiplier;
		}
		else
		{
			_properties.DamageReceivedDirectMult *= multiplier;
		}
	}
});
