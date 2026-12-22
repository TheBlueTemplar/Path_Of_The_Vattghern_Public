this.pov_brigand_brawler <- this.inherit("scripts/entity/tactical/human", {
	m = {},

	function create() {
		this.m.Type = this.Const.EntityType.PovBrigandBrawler;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.PovBrigandBrawler.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.UntidyMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.Raider;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/pov_brigand_brawler_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit() {
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.PovBrigandBrawler);
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_bandits");

		// Base skills/traits/perks
		::Legends.Perks.grant(this, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendPugilist);
		::Legends.Perks.grant(this, ::Legends.Perk.LegendMasteryUnarmed);
		::Legends.Perks.grant(this, ::Legends.Perk.Brawny);
		::Legends.Perks.grant(this, ::Legends.Perk.SteelBrow);
		::Legends.Actives.grant(this, ::Legends.Active.LegendKick);
		::Legends.Actives.grant(this, ::Legends.Active.ThrowDirt);
		::Legends.Actives.grant(this, ::Legends.Active.Recover);

		// Scaling stats and skills
		// scaling points: 50,100,150,200,250
		local day = ::Tactical.State.isScenarioMode() ? 0 : this.World.getTime().Days;
		if (day >= 50) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendPushTheAdvantage);
			b.MeleeSkill += 2;
			b.Bravery += 2;
			b.Hitpoints += 3;
		}

		if (day >= 100) {
			::Legends.Perks.grant(this, ::Legends.Perk.LegendMuscularity);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendAmbidextrous);
			b.Stamina += 3;
			b.Hitpoints += 3;
		}

		if (day >= 150) {
			::Legends.Perks.grant(this, ::Legends.Perk.CripplingStrikes);
			b.MeleeSkill += 2;
			b.Initiative += 2;
			b.DamageTotalMult += 0.03;
		}

		if (day >= 200) {
			::Legends.Perks.grant(this, ::Legends.Perk.Berserk);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendAssuredConquest);
			b.Bravery += 3;
			b.Hitpoints += 4;
			b.DamageTotalMult += 0.03;
		}

		if (day >= 250) {
			::Legends.Perks.grant(this, ::Legends.Perk.Underdog);
			b.MeleeSkill += 2;
			b.MeleeDefense += 2;
			b.RangedDefense += 2;
			b.Hitpoints += 4;
		}

		// DIFFICULTY MODIFIERS

		// Legendary Modifiers
		if (("Assets" in this.World)
			&& this.World.Assets != null
			&& this.World.Assets.getCombatDifficulty() == this.Const.Difficulty.Legendary)
		{
			::Legends.Perks.grant(this, ::Legends.Perk.Colossus);
			::Legends.Traits.grant(this, ::Legends.Trait.IronJaw);
			::Legends.Perks.grant(this, ::Legends.Perk.LegendClarity);
		}

		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;

		// CORPSE - MUTATION STUFF

		// Enemy Mutation System
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.High, ::TLW.EnemyMut.Melee, false);

		// Chaos Mutation
		::TLW.Chaos.add_mutation_all(this.actor, false);

		//Visuals

		// Scars
		if (this.Math.rand(1, 100) <= 50) {
			local tattooHead = this.getSprite("tattoo_head");
			tattooHead.setBrush("scar_02_head");
			tattooHead.Visible = true;
		}
	}

	function onAppearanceChanged(_appearance, _setDirty = true) {
		this.actor.onAppearanceChanged(_appearance, false);
		this.setDirty(true);
	}

	function onDeath(_killer, _skill, _tile, _fatalityType) {
		local gauntlet = this.m.Items.getItemAtSlot(this.Const.ItemSlot.Accessory);
		if (gauntlet != null && gauntlet.getID() == "accessory.pov_brigand_gauntlet" && gauntlet.isDroppedAsLoot()) {
			gauntlet.m.IsDroppedAsLoot = this.Math.rand(1, 100) <= 40;
		}
		this.human.onDeath(_killer, _skill, _tile, _fatalityType);
	}

	function assignRandomEquipment() {
		// Equipment (Armor, Helmets)
		this.m.Items.equip(::Legends.Items.pickArmor([
			[1, "pov_brigand_brawler_armor"]
		]));
		this.m.Items.equip(::Legends.Items.pickHelmet([
			[1, "pov_brigand_brawler_helmet"]
		]));
		this.m.Items.equip(this.new("scripts/items/accessory/gloves/pov_brigand_gauntlet"));
	}
});
