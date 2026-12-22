this.pov_ai_brawler_attack <- this.inherit("scripts/ai/tactical/behaviors/ai_attack_default", {
	m = {
		LastKickRound = -1
	},

	function hasStanceToBreak(_target) {
		return ::Legends.Effects.has(_target, ::Legends.Effect.Shieldwall)
			|| ::Legends.Effects.has(_target, ::Legends.Effect.Spearwall)
			|| ::Legends.Effects.has(_target, ::Legends.Effect.Riposte)
			|| ::Legends.Effects.has(_target, ::Legends.Effect.LegendReturnFavor);
	}

	function onEvaluate(_entity) {
		local attackScore = this.ai_attack_default.onEvaluate(_entity);
		if (this.m.LastKickRound == ::Time.getRound() || _entity.getMoraleState() == ::Const.MoraleState.Fleeing
			|| !this.getAgent().hasVisibleOpponent()) return attackScore;

		local kick = ::Legends.Actives.get(_entity, ::Legends.Active.LegendKick);
		if (kick == null || !kick.isUsable() || !kick.isAffordable()) return attackScore;

		local targets = this.queryTargetsInMeleeRange(kick.getMinRange(), kick.getMaxRange(), kick.getMaxLevelDifference());
		targets = targets.filter(@(_, target) kick.isUsableOn(target.getTile()) && kick.getHitchance(target) >= 45);
		local self = this;
		local stanceTargets = targets.filter(@(_, target) self.hasStanceToBreak(target));
		local best = this.queryBestMeleeTarget(_entity, kick, stanceTargets);

		if (best.Target == null) {
			// Save a discounted Kick for the end of the sequence if there is still time to punch first.
			if (attackScore > 0 && (kick.m.SkillsUsed == 0
				|| _entity.getActionPoints() >= this.m.Skill.getActionPointCost() + kick.getActionPointCost()
					+ 2 * _entity.getCurrentProperties().AdditionalActionPointCost))
				return attackScore;

			best = this.queryBestMeleeTarget(_entity, kick, targets);
			if (best.Target == null) return attackScore;
		}

		this.m.Skill = kick;
		this.m.TargetTile = best.Target.getTile();
		local kickScore = ::Const.AI.Behavior.Score.Attack * best.Score
			* this.getProperties().BehaviorMult[this.m.ID] * this.getFatigueScoreMult(kick);
		return ::Math.maxf(attackScore, kickScore);
	}

	function onExecute(_entity) {
		if (!this.m.IsFirstExecuted && this.m.TargetTile != null && this.m.TargetTile.IsOccupiedByActor
			&& this.m.Skill.getID() == ::Legends.Actives.getID(::Legends.Active.LegendKick))
			this.m.LastKickRound = ::Time.getRound();

		return this.ai_attack_default.onExecute(_entity);
	}
});
