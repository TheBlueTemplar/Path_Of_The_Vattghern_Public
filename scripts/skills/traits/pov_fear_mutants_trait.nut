local mutantKillChances = [4, 3, 2, 1];
local forsakenKillChance = 5;

this.pov_fear_mutants_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.pov_fear_mutants";
		this.m.Name = "Fear of Mutants";
		this.m.Icon = "ui/traits/pov_fear_mutants.png";
		this.m.Description = "Some past event or particularly convincing story in this character\'s life has left them scared of what mutants are capable of, making this character less reliable when facing them on the battlefield.";
		this.m.Excluded = [
			"trait.fearless",
			"trait.brave",
			"trait.determined",
			"trait.cocky",
			"trait.bloodthirsty",
			"trait.legend_aggressive",
			"trait.legend_ambitious",
			"trait.legend_natural",
			"trait.legend_pragmatic",
			"trait.legend_hate_mutants"
		];
	}

	function getTooltip()
	{
		local positiveColor = this.Const.UI.Color.PositiveValue;
		local mutantChanceText = "The chance to lose this trait after killing a mutant depends on combat difficulty.";
		if ("Assets" in this.World && this.World.Assets != null)
		{
			local chance = mutantKillChances[this.World.Assets.getCombatDifficulty()];
			mutantChanceText = format("Killing a mutant has a [color=%s]%d%%[/color] chance to remove this trait.", positiveColor, chance);
		}

		return [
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
				id = 10,
				type = "text",
				icon = "ui/icons/bravery.png",
				text = "[color=" + this.Const.UI.Color.NegativeValue + "]-10[/color] Resolve when in battle against mutants."
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/pov_melee_ranged_skill.png",
				text = "[color=" + this.Const.UI.Color.NegativeValue + "]-4[/color] Melee and Ranged Skill when in battle against mutants."
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = "[color=" + this.Const.UI.Color.NegativeValue + "]-8%[/color] Damage against mutants."
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = mutantChanceText + format(" Killing a Forsaken has a [color=%s]%d%%[/color] chance on any difficulty.", positiveColor, forsakenKillChance)
			},
			{
				id = 12,
				type = "text",
				icon = this.getIcon(),
				text = "Dabbling in the power of mutations might upset this character"
			}
		];
	}

	function onUpdate( _properties )
	{
		if (!this.getContainer().getActor().isPlacedOnMap())
		{
			// If not in battle, then this should be a trait and not a status effect
			this.m.Type = ::Const.SkillType.Trait;
			return;
		}

		local fightingMutants = false;
		local enemies = this.Tactical.Entities.getAllHostilesAsArray();

		foreach( enemy in enemies )
		{
			if (enemy.getFlags().has("mutant"))
			{
				fightingMutants = true;
				break;
			}
		}

		if (fightingMutants)
		{
			_properties.Bravery -= 10;
			_properties.MeleeSkill -= 4;
			_properties.RangedSkill -= 4;
			// Make this a status effect so it will be visible for the battle
			this.m.Type = ::Const.SkillType.StatusEffect;
		} else {
			// Make this a trait so it will not be visible for the battle
			this.m.Type = ::Const.SkillType.Trait;
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties)
	{
		if (_targetEntity != null)
		{
			if(_targetEntity.getFlags().has("mutant"))
			{
				_properties.DamageTotalMult *= 0.92;
			}
		}
	}

	function onTargetKilled( _targetEntity, _skill )
	{
		if (_targetEntity == null || !("Assets" in this.World) || this.World.Assets == null)
		{
			return;
		}

		local type = _targetEntity.getType();
		local isForsaken = type == this.Const.EntityType.PovForsaken
			|| type == this.Const.EntityType.PovForsaken_High
			|| type == this.Const.EntityType.PovForsaken_Boss
			|| _targetEntity.getSkills().hasSkill("background.pov_forsaken");
		if (!isForsaken && !_targetEntity.getFlags().has("mutant"))
		{
			return;
		}

		local chance = isForsaken ? forsakenKillChance : mutantKillChances[this.World.Assets.getCombatDifficulty()];
		if (this.Math.rand(1, 100) <= chance)
		{
			this.getContainer().remove(this);
		}
	}

});
