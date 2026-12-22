this.pov_punch_monk <- this.inherit("scripts/entity/tactical/human", {
	m = {},

	function create() {
		this.m.Type = this.Const.EntityType.PovPunchMonk;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.PovPunchMonk.XP;
		this.human.create();
		this.m.Bodies = this.Const.Bodies.SouthernMale;
		this.m.Faces = this.Const.Faces.SouthernMale;
		this.m.Hairs = this.Const.Hair.SouthernMale;
		this.m.HairColors = this.Const.HairColors.Southern;
		this.m.Beards = this.Const.Beards.SouthernUntidy;
		this.m.BeardChance = 25;
		this.m.Ethnicity = 1;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/pov_punch_monk_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit() {
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.PovPunchMonk);
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_nomads");

		// Base skills/traits/perks
		::Legends.Perks.grant(this, ::Legends.Perk.Nimble);
		::Legends.Perks.grant(this, ::Legends.Perk.Overwhelm);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendMasteryUnarmed);
		::Legends.Actives.grant(this, ::Legends.Active.LegendGrapple);
		::Legends.Actives.grant(this, ::Legends.Active.LegendChoke);
		::Legends.Actives.grant(this, ::Legends.Active.LegendTackle);
		::Legends.Actives.grant(this, ::Legends.Active.ThrowDirt);
		::Legends.Actives.grant(this, ::Legends.Active.Recover);
		this.m.Skills.add(this.new("scripts/skills/pov_punch_monk_passive"));

		// Scaling stats and skills
		// scaling points: 50,100,150,200,250
		local day = ::Tactical.State.isScenarioMode() ? 0 : this.World.getTime().Days;
		if (day >= 50) {
			::Legends.Perks.grant(this, ::Legends.Perk.BattleFlow);
		}

		if (day >= 100) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendAmbidextrous);
		}

		if (day >= 150) {
			::Legends.Perks.grant(this, ::Legends.Perk.CripplingStrikes);
			::Legends.Perks.grant(this, ::Legends.Perk.SteelBrow);
			::Legends.Perks.grant(this, ::Legends.Perk.Relentless);
		}

		if (day >= 200) {
			::Legends.Perks.grant(this, ::Legends.Perk.Underdog);
			::Legends.Traits.grant(this, ::Legends.Trait.SureFooting);
		}

		if (day >= 250) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendAssuredConquest);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendMuscularity);
		}

		// DIFFICULTY MODIFIERS

		// Legendary Modifiers
		if (("Assets" in this.World)
			&& this.World.Assets != null
			&& this.World.Assets.getCombatDifficulty() == this.Const.Difficulty.Legendary)
		{
			::Legends.Traits.grant(this, ::Legends.Trait.IronJaw);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendClarity);
			b.DamageTotalMult *= 1.10;
		}

		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;

		// CORPSE - MUTATION STUFF

		// Enemy Mutation System
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Medium, ::TLW.EnemyMut.MeleeSouth, false);

		// Chaos Mutation
		::TLW.Chaos.add_mutation_all(this.actor, false);
	}

	function onAppearanceChanged(_appearance, _setDirty = true) {
		this.actor.onAppearanceChanged(_appearance, false);
		this.setDirty(true);
	}

	function onDeath(_killer, _skill, _tile, _fatalityType) {
		local wraps = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Accessory);
		if (wraps != null && wraps.getID() == "accessory.pov_monk_wraps" && wraps.isDroppedAsLoot()) {
			wraps.m.IsDroppedAsLoot = this.Math.rand(1, 100) <= 40;
		}
		this.human.onDeath(_killer, _skill, _tile, _fatalityType);
	}

	function assignRandomEquipment() {
		// Equipment (Armor, Helmets)
		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, "pov_punch_monk_armor"]
		]));
		this.m.Items.equip(::Legends.Items.pickHelmet([
			[1, "pov_punch_monk_helmet"]
		]));
		this.m.Items.equip(this.new("scripts/items/accessory/gloves/pov_monk_wraps"));
	}
});
