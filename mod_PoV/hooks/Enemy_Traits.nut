::TLW.EntityTraits <- {
	// New Enemy Trait System
	// Currently implemented for humanoid enemies, they can get rando traits!
	add_random_traits = function (_actor) {
		// fallbacks
		if (_actor.getAIAgent() == null) {
			return;
		}

		//Summoned entities currently CAN have Traits (no issue with me)
		//Fallback-Fix for enemies getting Trait when rising from dead
		if (_actor.isResurrected()) {
			return;
		}

		local possiblePositiveTraits = [ // List of all possible Positive Traits (18)
			"pov_pluviophile_trait",
			"strong_trait",
			"tough_trait",
			"dexterous_trait",
			"sure_footing_trait",
			"iron_lungs_trait",
			"iron_jaw_trait",
			"athletic_trait",
			"brute_trait",
			"weasel_trait",
			"huge_trait",
			"legend_aggressive_trait",
			"legend_martial_trait",
			"legend_unpredictable_trait",
			"legend_pragmatic_trait",
			"legend_steady_hands_trait",
			"swift_trait",
			"night_owl_trait"
		];

		local possibleNegativeTraits = [ // List of all possible Negative Traits (16)
			"hesitant_trait",
			"tiny_trait",
			"clumsy_trait",
			//"fat_trait", // some error with getBackground() lmao
			"ailing_trait",
			"bleeder_trait",
			"fragile_trait",
			"asthmatic_trait",
			"clubfooted_trait",
			"fainthearted_trait",
			"paranoid_trait",
			"craven_trait",
			"legend_predictable_trait",
			"legend_light_trait",
			"cocky_trait",
			"weasel_trait",
			"night_blind_trait"
		];

		local difficulty = ::Const.Difficulty.Normal;
		if ("World" in getroottable() && ::World != null && "Assets" in ::World && ::World.Assets != null) {
			difficulty = ::World.Assets.getCombatDifficulty();
		}
		local positiveChance = [3, 4, 5, 8][difficulty];
		local negativeChance = [8, 5, 4, 3][difficulty];

		// Test(s)
		//positiveChance = 100;
		//negativeChance = 100;

		// Roll a Positive Trait Number
		local roll = this.Math.rand(1.0, 100.0);
		local positiveTrait = possiblePositiveTraits[this.Math.rand(0, possiblePositiveTraits.len() - 1)];
		//::TLW.Mod.Debug.printLog("Rolling for Trait: " + roll + " vs " + positiveChance);

		if (roll <= positiveChance) {
			// Apply Positive Trait
			::TLW.Mod.Debug.printLog("Rolled Positive Trait: " + positiveTrait);

			local posTrait = this.new("scripts/skills/traits/" + positiveTrait);
			posTrait.m.Type = ::Const.SkillType.StatusEffect; // Make it Visible in Battle
			posTrait.m.Name = "[color=" + ::Const.UI.Color.povEnemyTraitPositive + "]" + posTrait.m.Name
				+ "[/color]"; // Color to differenciate
			_actor.getSkills().add(posTrait);
			//::TLW.EnemyMut.TraitFactory[Traits](_actor, _hard);
			// ::logDebug("Added Positive Trait: " + positiveTrait + " to " + _actor.getName());
		}

		// Roll a Negative Trait Number
		local roll2 = this.Math.rand(1.0, 100.0);
		local negativeTrait = possibleNegativeTraits[this.Math.rand(0, possibleNegativeTraits.len() - 1)];
		//::TLW.Mod.Debug.printLog("Rolling for Trait: " + roll + " vs " + positiveChance);

		if (roll2 <= negativeChance) {
			// Apply Negative Trait
			::TLW.Mod.Debug.printLog("Rolled Negative Trait: " + negativeTrait);

			local negTrait = this.new("scripts/skills/traits/" + negativeTrait);
			negTrait.m.Type = ::Const.SkillType.StatusEffect; // Make it Visible in Battle
			negTrait.m.Name = "[color=" + ::Const.UI.Color.povEnemyTraitNegative + "]" + negTrait.m.Name
				+ "[/color]"; // Color to differenciate
			_actor.getSkills().add(negTrait);
			//::TLW.EnemyMut.TraitFactory[Traits](_actor, _hard);
			// ::logDebug("Added Negative Trait: " + negativeTrait + " to " + _actor.getName());
		}
	}
}
