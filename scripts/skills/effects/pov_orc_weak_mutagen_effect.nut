this.pov_orc_weak_mutagen_effect <- this.inherit("scripts/skills/skill", {
	m = {
		SkillCount = 0,
		RageStacks = 0
	},
	function create()
	{
		this.m.ID = "effects.pov_orc_weak_mutagen";
		this.m.Name = "Orcish Aggression";
		this.m.Icon = "skills/pov_orcber_mutant.png";
		this.m.IconMini = "pov_mini_orcber_mutant";
		this.m.Overlay = "orc1";
		this.m.Type = this.Const.SkillType.Trait;
		this.m.Order = this.Const.SkillOrder.Background + 1;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = false;
		this.m.IsStacking = false;
	}

	function getDescription()
	{
		return "[color=" + this.Const.UI.Color.povPerkBlue + "]Kinetic Fibers[/color]: This character\'s muscles have mutated in such a way that they allow the use of large, unwieldy orc weapons, while also improving the user's strength.\n\n[color=" + this.Const.UI.Color.povPerkBlue + "]Heightened Aggressiveness[/color]: This character\'s nervous system was tweaked to be a pool of endless rage. The Vatt\'ghern gains the charge ability, but has little mind to defend himself properly. When injured, they receive a temporary boost to their aggression.";
	}

	function getTooltip()
	{
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Can wield [color=" + this.Const.UI.Color.PositiveValue + "]orc weapons[/color] without the fatigue penalty on use."
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Gets [color=" + this.Const.UI.Color.PositiveValue + "]Temporary Buffs[/color] when injured."
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Gains the ability to [color=" + this.Const.UI.Color.povTooltipBlue + "]charge[/color] and stun opponents."
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "Does [color=" + this.Const.UI.Color.PositiveValue + "]+6%[/color] overall damage."
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = "Loses [color=" + this.Const.UI.Color.NegativeValue + "]20%[/color] plus flat [color=" + this.Const.UI.Color.NegativeValue + "]8[/color] Ranged Defense."
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = "Has [color=" + this.Const.UI.Color.NegativeValue + "]-5[/color] Melee Defense for each surrounding enemy."
			}
		];

		ret.push({
			id = 90,
			type = "text",
			icon = "ui/icons/block.png",
			text = "Attacks ignore [color=%positive%]25%[/color] of the target's Block. Orc Charge ignores [color=%positive%]50%[/color]."
		});
		return ret;
	}

	

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill.isAttack())
		{
			local bypass = _skill.getID() == "actives.pov_charge" ? 0.50 : 0.25;
			_skill.m.BlockBypass = ::Math.minf(1.0, _skill.m.BlockBypass + bypass);
		}
	}

	function onUpdate( _properties )
	{
		// Buffs
		// Charge Ability
		_properties.DamageTotalMult *= 1.06;
		_properties.IsProficientWithHeavyWeapons = true;
		// Debuffs
		_properties.RangedDefenseMult *= 0.80;
		_properties.RangedDefense += -8;
		_properties.SurroundedDefense -= 5;

	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.pov_charge"))
		{
			this.m.Container.add(::new("scripts/skills/actives/pov_charge_skill"));
		}

		this.getContainer().getActor().getCurrentProperties().IsProficientWithHeavyWeapons = true;
		local equippedItem = this.getContainer().getActor().getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);

		if (equippedItem != null)
		{
			this.getContainer().getActor().getItems().unequip(equippedItem);
			this.getContainer().getActor().getItems().equip(equippedItem);
		}

		equippedItem = this.getContainer().getActor().getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);

		if (equippedItem != null)
		{
			this.getContainer().getActor().getItems().unequip(equippedItem);
			this.getContainer().getActor().getItems().equip(equippedItem);
		}
	}


	function isHidden()
	{
		return this.inBattleHiddenCheck();
	}

	function inBattleHiddenCheck()
	{
		if (!("State" in this.Tactical) || this.Tactical.State == null)
		{
			return false;
		}

		return true;
	}

});

