this.pov_ai_punch_monk_attack <- this.inherit("scripts/ai/tactical/behaviors/ai_attack_default", {
	m = {},

	function onEvaluate(_entity) {
		local attackScore = this.ai_attack_default.onEvaluate(_entity);
		if (_entity.getMoraleState() == ::Const.MoraleState.Fleeing || !this.getAgent().hasVisibleOpponent()) {
			return attackScore;
		}

		local choke = ::Legends.Actives.get(_entity, ::Legends.Active.LegendChoke);
		if (choke == null || !choke.isUsable()) {
			return attackScore;
		}

		local grappled = @(target) ::Legends.Effects.has(target, ::Legends.Effect.LegendGrappled);
		local knockedOver = @(target) ::Legends.Effects.has(target, ::Legends.Effect.LegendKnockedOver);
		local choked = @(target) ::Legends.Effects.has(target, ::Legends.Effect.LegendChoked);
		local score = this.evaluateAttack(_entity, choke,
			@(target) grappled(target) || knockedOver(target) || choked(target));
		if (score > 0) {
			return ::Math.maxf(score, attackScore);
		}

		local grapple = ::Legends.Actives.get(_entity, ::Legends.Active.LegendGrapple);
		local tackle = ::Legends.Actives.get(_entity, ::Legends.Active.LegendTackle);
		local canFollowUp = @(skill) skill != null
			&& _entity.getActionPoints() >= skill.getActionPointCost() + choke.getActionPointCost()
			&& _entity.getFatigue() + skill.getFatigueCost() + choke.getFatigueCost() <= _entity.getFatigueMax();

		// Tackle lets nearby allies exploit the defense penalty. Grapple sets up a stronger Choke.
		if (tackle != null && tackle.isAffordable()) {
			score = this.evaluateAttack(_entity, tackle, @(target) !grappled(target) && !knockedOver(target)
				&& target.getTile().getZoneOfControlCountOtherThan(target.getAlliedFactions()) >= 2);
			if (score > 0) {
				return ::Math.maxf(score, attackScore);
			}
		}

		if (canFollowUp(grapple)) {
			score = this.evaluateAttack(_entity, grapple, @(target) !grappled(target) && !knockedOver(target)
				&& !target.getCurrentProperties().IsImmuneToDisarm);
			if (score > 0) {
				return ::Math.maxf(score, attackScore);
			}
		}

		score = this.evaluateAttack(_entity, choke, @(target) target.getArmor(::Const.BodyPart.Head) >= 60);
		return score > 0 ? ::Math.maxf(score, attackScore) : attackScore;
	}

	function evaluateAttack(_entity, _skill, _matches) {
		if (!_skill.isUsable() || !_skill.isAffordable()) {
			return 0.0;
		}

		local targets = this.queryTargetsInMeleeRange(_skill.getMinRange(), _skill.getMaxRange(), _skill.getMaxLevelDifference());
		targets = targets.filter(@(_, target) _matches(target)
			&& _skill.isUsableOn(target.getTile()) && _skill.getHitchance(target) >= 45);
		local best = this.queryBestMeleeTarget(_entity, _skill, targets);
		if (best.Target == null || best.Score <= 0.0) {
			return 0.0;
		}

		local score = ::Const.AI.Behavior.Score.Attack * best.Score
			* this.getProperties().BehaviorMult[this.m.ID] * this.getFatigueScoreMult(_skill);
		if (score > 0) {
			this.m.Skill = _skill;
			this.m.TargetTile = best.Target.getTile();
		}
		return score;
	}
});
