this.pov_ai_vattghern_combat <- this.inherit("scripts/ai/tactical/behaviors/ai_attack_default", {
	m = {
		Signs = ["actives.pov_igni", "actives.pov_aard", "actives.pov_bront", "actives.pov_axii", "actives.pov_quen"],
		Round = -1,
		SignsCast = 0,
		HasStepped = false,
		LookForExit = false,
		Plan = null
	},

	function onEvaluate(_entity) {
		this.m.Plan = null;
		local round = ::Time.getRound();
		if (this.m.Round != round) {
			this.m.Round = round;
			this.m.SignsCast = 0;
			this.m.HasStepped = false;
			this.m.LookForExit = false;
		}

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP
			|| _entity.getMoraleState() == ::Const.MoraleState.Fleeing
			|| !this.getAgent().hasVisibleOpponent()) {
			return 0.0;
		}

		local origin = _entity.getTile();
		local props = _entity.getCurrentProperties();
		local enemies = this.queryTargetsInMeleeRange(1, 8, 99);
		local budget = { AP = _entity.getActionPoints(), Fatigue = _entity.getFatigueMax() - _entity.getFatigue() };
		local melee = origin.getZoneOfControlCountOtherThan(_entity.getAlliedFactions());
		local canStep = !this.m.HasStepped && (this.m.SignsCast == 0 || this.m.LookForExit)
			&& melee == 0 && !props.IsRooted && !props.IsStunned;
		local steps = canStep ? this.getSteps(_entity, origin, budget) : [];

		if (this.m.LookForExit) {
			local retreat = this.getRetreatStep(_entity, origin, steps, enemies);
			if (retreat != null) {
				this.m.Plan = { Move = retreat, Value = 130.0 };
				return this.toBehaviorScore(130.0);
			}
		}

		local attacks = this.getReadyAttacks(_entity);
		local sword = this.getSwordPlan(_entity, origin, enemies, attacks, budget);
		local best = sword;
		if (this.m.SignsCast < 2) {
			local damageCache = {};
			foreach (id in this.m.Signs) {
				local sign = _entity.getSkills().getSkillByID(id);
				if (!this.canUse(_entity, sign, budget)) {
					continue;
				}

				local plan = this.getSignPlan(_entity, origin, enemies, sign, budget, damageCache);
				local keepsSword = sword != null && this.canFollowWithAttack(_entity, attacks, origin, enemies, sign, budget);
				if (plan != null && sword != null && !plan.Finish && plan.Hits == 1) {
					if (id == "actives.pov_bront") {
						plan.Value *= 0.60;
					} else if (id == "actives.pov_igni") {
						plan.Value *= 0.85;
					}
				}
				if (plan != null && !this.m.LookForExit) {
					if (keepsSword) {
						plan.Value += 9.0;
					} else if (sword != null && sword.Finish && !plan.Finish) {
						plan.Value *= 0.70;
					}
				}
				if (plan != null && (best == null || plan.Value > best.Value)) {
					best = plan;
				}

				// Step only for an appreciably better multi-target cast that leaves a weapon follow-up.
				if (this.m.SignsCast == 0 && (id == "actives.pov_igni" || id == "actives.pov_aard" || id == "actives.pov_bront")) {
					foreach (step in steps) {
						local exposure = step.Tile.getZoneOfControlCountOtherThan(_entity.getAlliedFactions());
						if ((exposure >= 3 && _entity.getHitpointsPct() < 0.70)
							|| !this.canUse(_entity, sign, step.Budget)
							|| !this.canFollowWithAttack(_entity, attacks, step.Tile, enemies, sign, step.Budget)) {
							continue;
						}
						local next = this.getSignPlan(_entity, step.Tile, enemies, sign, step.Budget, damageCache);
						if (next == null || next.Hits < 2 || next.Hits <= (plan == null ? 0 : plan.Hits)) {
							continue;
						}
						next.Value -= 8.0 * step.AP + 8.0 * ::Math.max(0, exposure - 1);
						if ((plan == null || next.Value > plan.Value + 16.0) && (best == null || next.Value > best.Value + 10.0)) {
							next.Move = step;
							best = next;
						}
					}
				}
			}
		}

		this.m.Plan = best;
		return best == null ? 0.0 : this.toBehaviorScore(best.Value);
	}

	function getReadyAttacks(_entity) {
		local attacks = [];
		foreach (id in this.m.PossibleSkills) {
			if (this.m.Signs.find(id) != null) {
				continue;
			}
			local skill = _entity.getSkills().getSkillByID(id);
			if (skill != null && skill.isAttack() && !skill.isAOE() && skill.isUsable() && attacks.find(skill) == null) {
				attacks.push(skill);
			}
		}
		return attacks;
	}

	function getActionCost(_entity, _skill) {
		return _skill.getActionPointCost() + _entity.getCurrentProperties().AdditionalActionPointCost;
	}

	function canUse(_entity, _skill, _budget) {
		return _skill != null && _skill.isUsable() && this.getActionCost(_entity, _skill) <= _budget.AP
			&& _skill.getFatigueCost() <= _budget.Fatigue;
	}

	function canFollowWithAttack(_entity, _attacks, _origin, _enemies, _sign, _budget) {
		local ap = _budget.AP - this.getActionCost(_entity, _sign);
		local fatigue = _budget.Fatigue - _sign.getFatigueCost();
		foreach (skill in _attacks) {
			if (this.getActionCost(_entity, skill) > ap || skill.getFatigueCost() > fatigue) {
				continue;
			}
			foreach (target in _enemies) {
				if (skill.isUsableOn(target.getTile(), _origin)) {
					return true;
				}
			}
		}
		return false;
	}

	function getSwordPlan(_entity, _origin, _enemies, _attacks, _budget) {
		local best = null;
		foreach (skill in _attacks) {
			if (!this.canUse(_entity, skill, _budget)) {
				continue;
			}
			foreach (target in _enemies) {
				if (!skill.isUsableOn(target.getTile(), _origin)) {
					continue;
				}
				local hit = this.getHitValue(skill, target);
				local value = hit.Value * this.getFatigueScoreMult(skill);
				if (best == null || value > best.Value) {
					best = { Skill = skill, Tile = target.getTile(), Value = value, Finish = hit.Finish, Move = null, Escape = false };
				}
			}
		}
		return best;
	}

	function getSignPlan(_entity, _origin, _enemies, _skill, _budget, _damageCache) {
		local id = _skill.getID();
		local secondSign = this.m.SignsCast > 0;
		if (id == "actives.pov_quen") {
			local value = this.scoreQuen(_entity, _origin, _enemies, _skill, _budget);
			return value > 0 ? { Skill = _skill, Tile = _origin, Value = value, Hits = 0, Finish = false, Move = null, Escape = false } : null;
		}
		if (secondSign && id != "actives.pov_axii") {
			return null;
		}

		local cones = id == "actives.pov_igni" || id == "actives.pov_aard";
		local aims = [];
		if (cones) {
			for (local i = 0; i < 6; ++i) {
				if (_origin.hasNextTile(i)) {
					aims.push(_origin.getNextTile(i));
				}
			}
		} else {
			foreach (target in _enemies) {
				aims.push(target.getTile());
			}
		}

		local best = null;
		foreach (tile in aims) {
			if (!_skill.isUsableOn(tile, _origin)) {
				continue;
			}
			local score;
			if (cones) {
				score = this.scoreCone(_entity, _origin, tile, _skill, _budget, _damageCache);
			} else if (id == "actives.pov_bront") {
				local target = tile.getEntity();
				local hit = this.getCachedHit(_skill, target, _damageCache);
				local chain = this.scoreBounce(_entity, _skill, tile, _origin, [target.getID()], ::Math.min(2, _skill.m.LightningBounceNum), _damageCache);
				score = { Value = hit.Value + chain.Value, Hits = chain.Hits + 1, Finish = hit.Finish, Escape = false };
			} else {
				local value = this.scoreAxii(_entity, _origin, tile.getEntity());
				score = { Value = value, Hits = 1, Finish = false, Escape = false };
			}
			if (score == null || score.Value <= 0 || secondSign && score.Value < 65.0) {
				continue;
			}
			local value = score.Value * this.getFatigueScoreMult(_skill);
			if (best == null || value > best.Value) {
				best = { Skill = _skill, Tile = tile, Value = value, Hits = score.Hits, Finish = score.Finish, Move = null, Escape = score.Escape };
			}
		}
		return best;
	}

	function getHitValue(_skill, _target) {
		local damage = _skill.getExpectedDamage(_target);
		local hp = _target.getHitpoints();
		local bypass = "BlockBypass" in _skill.m ? _skill.m.BlockBypass : 0.0;
		local block = _target.getBlock() * (1.0 - bypass);
		local wounds = ::Math.maxf(0.0, damage.HitpointDamage + damage.DirectDamage - block);
		local armor = ::Math.maxf(0.0, damage.ArmorDamage - block);
		local chance = _skill.isUsingHitchance() ? _skill.getHitchance(_target) / 100.0 : 1.0;
		local lethal = wounds >= hp;
		local value = chance * (1.2 * ::Math.minf(wounds, hp) + 0.45 * armor + (lethal ? 35.0 : 0.0));
		return { Value = value, Finish = lethal && chance >= 0.65, Chance = chance };
	}

	function getCachedHit(_skill, _target, _cache) {
		local key = _skill.getID() + ":" + _target.getID();
		if (!(key in _cache)) {
			_cache[key] <- this.getHitValue(_skill, _target);
		}
		return _cache[key];
	}

	function scoreCone(_entity, _origin, _tile, _skill, _budget, _cache) {
		local aard = _skill.getID() == "actives.pov_aard";
		local value = 0.0;
		local hits = 0;
		local pushes = 0;
		local intensity = _entity.getCurrentProperties().SignIntensity;
		local knockChance = ::Math.maxf(0.01, ::Math.minf(1.0, 0.30 + intensity));
		local finish = false;
		foreach (tile in _skill.getAffectedTiles(_tile, _origin)) {
			if (!tile.IsOccupiedByActor) {
				continue;
			}
			local target = tile.getEntity();
			if (::Legends.S.isEntityNullOrDead(target) || !target.isAttackable() || target.getID() == _entity.getID()) {
				continue;
			}
			if (target.isAlliedWith(_entity)) {
				return null;
			}
			if (!tile.IsVisibleForEntity) {
				continue;
			}

			local hit = this.getCachedHit(_skill, target, _cache);
			++hits;
			value += hit.Value;
			finish = finish || hit.Finish;
			local skills = target.getSkills();
			if (aard) {
				if (!target.isTurnDone() && !target.getCurrentProperties().IsStunned) {
					value += 8.0 * hit.Chance;
				}
				if (!target.getCurrentProperties().IsImmuneToKnockBackAndGrab) {
					local destination = _skill.findTileToKnockBackTo(_origin, tile);
					if (destination != null) {
						if (skills.hasSkill("effects.shieldwall") || skills.hasSkill("effects.spearwall") || skills.hasSkill("effects.riposte")) {
							value += 40.0 * hit.Chance * knockChance;
						}
						if (destination.Level < tile.Level || destination.IsBadTerrain && !tile.IsBadTerrain) {
							value += 24.0 * hit.Chance * knockChance;
						}
						if (target.isExertingZoneOfControl() && _origin.getDistanceTo(tile) == 1
							&& _origin.getDistanceTo(destination) > 1 && hit.Chance * knockChance >= 0.40) {
							++pushes;
						}
					}
				}
			} else if (!skills.hasSkill("effects.pov_burning") && !target.getCurrentProperties().IsImmuneToFire) {
				value += 16.0 * hit.Chance * ::Math.minf(1.0, 0.35 + intensity);
			}
		}
		if (hits == 0) {
			return null;
		}

		local melee = _origin.getZoneOfControlCountOtherThan(_entity.getAlliedFactions());
		local underPressure = _entity.getHitpointsPct() <= 0.50;
		local escape = aard && underPressure && melee > 0 && pushes >= melee
			&& _budget.AP - this.getActionCost(_entity, _skill) >= 2;
		if (escape) {
			value += 58.0;
		} else if (aard && underPressure && melee >= 2 && pushes > 0) {
			value += 22.0;
		} else if (aard && pushes > 0 && hits >= 2) {
			value -= 12.0;
		}
		return { Value = value, Hits = hits, Finish = finish, Escape = escape };
	}

	function scoreBounce(_entity, _skill, _tile, _origin, _used, _remaining, _cache) {
		local result = { Value = 0.0, Hits = 0 };
		if (_remaining <= 0) {
			return result;
		}
		local next = _skill.searchTargets(_entity, _skill.searchTiles(_tile, _origin), _used)
			.filter(@(_, tile) tile.IsVisibleForEntity && !::Legends.S.isEntityNullOrDead(tile.getEntity()));
		if (next.len() == 0) {
			return result;
		}
		foreach (tile in next) {
			local target = tile.getEntity();
			_used.push(target.getID());
			local later = this.scoreBounce(_entity, _skill, tile, _origin, _used, _remaining - 1, _cache);
			_used.pop();
			result.Value += this.getCachedHit(_skill, target, _cache).Value + later.Value;
			result.Hits = ::Math.max(result.Hits, 1 + later.Hits);
		}
		result.Value *= 0.72 / next.len();
		return result;
	}

	function scoreAxii(_entity, _origin, _target) {
		local props = _target.getCurrentProperties();
		local skills = _target.getSkills();
		if (_target.isTurnDone() || _target.isNonCombatant() || props.IsStunned
			|| _target.getMoraleState() == ::Const.MoraleState.Fleeing || props.IsImmuneToStun && props.IsImmuneToDaze) {
			return 0.0;
		}

		local distance = _origin.getDistanceTo(_target.getTile());
		local immediate = distance <= _target.getIdealRange() + 1 || _target.isArmedWithRangedWeapon();
		local rally = skills.hasActive(::Legends.Active.RallyTheTroops);
		if (!immediate && !rally) {
			return 0.0;
		}

		local intensity = _entity.getCurrentProperties().SignIntensity;
		local stun = props.IsImmuneToStun ? 0.0 : ::Math.minf(1.0, 0.40 + intensity);
		local daze = props.IsImmuneToDaze || skills.hasSkill("effects.dazed") ? 0.0 : ::Math.minf(1.0, 0.50 + intensity);
		local value = 34.0 + ::Math.maxf(props.getMeleeSkill(), props.getRangedSkill()) * 0.26;
		if (_target.getActionPoints() < 4) {
			value *= 0.45;
		}
		if (rally) {
			value += 20.0;
		}
		if (distance == 1 && _target.isExertingZoneOfControl()) {
			value += 10.0;
		}
		return value * (stun + (1.0 - stun) * daze * 0.55);
	}

	function scoreQuen(_entity, _origin, _enemies, _skill, _budget) {
		if (_entity.getSkills().hasSkill("effects.pov_quen")) {
			return 0.0;
		}

		local danger = 0.0;
		local canAdvance = _budget.AP - this.getActionCost(_entity, _skill) >= 6;
		foreach (enemy in _enemies) {
			if (enemy.isTurnDone() || enemy.isNonCombatant() || enemy.getCurrentProperties().IsStunned
				|| enemy.getMoraleState() == ::Const.MoraleState.Fleeing || enemy.getActionPoints() < 4) {
				continue;
			}
			local distance = _origin.getDistanceTo(enemy.getTile());
			local reach = enemy.getIdealRange();
			if (distance <= reach) {
				danger += 1.0;
			} else if (canAdvance && distance <= reach + 2 && !enemy.isArmedWithRangedWeapon()) {
				danger += 0.65;
			}
		}
		local wounded = _entity.getHitpointsPct() <= 0.45;
		if (danger < (wounded ? 1.0 : 1.6) || this.m.SignsCast > 0 && !wounded && danger < 2.5) {
			return 0.0;
		}
		return 18.0 + ::Math.minf(3.0, danger) * 15.0 + (wounded ? 30.0 : 0.0);
	}

	function getSteps(_entity, _origin, _budget) {
		local steps = [];
		local apCosts = _entity.getActionPointCosts();
		local fatigueCosts = _entity.getFatigueCosts();
		local props = _entity.getCurrentProperties();
		for (local i = 0; i < 6; ++i) {
			if (!_origin.hasNextTile(i)) {
				continue;
			}
			local tile = _origin.getNextTile(i);
			local height = tile.Level - _origin.Level;
			if (!tile.IsEmpty || tile.IsBadTerrain || ::Math.abs(height) > _entity.getMaxTraversibleLevels()) {
				continue;
			}
			local ap = apCosts[tile.Type] + (height != 0 ? _entity.getLevelActionPointCost() : 0);
			local fatigue = fatigueCosts[tile.Type] + (height != 0 ? _entity.getLevelFatigueCost() : 0);
			fatigue += height > 0 ? ::Const.Movement.LevelClimbingFatigueCost : 0;
			fatigue *= props.FatigueEffectMult;
			if (ap <= _budget.AP && fatigue <= _budget.Fatigue) {
				steps.push({ Tile = tile, AP = ap, Budget = { AP = _budget.AP - ap, Fatigue = _budget.Fatigue - fatigue } });
			}
		}
		return steps;
	}

	function getRetreatStep(_entity, _origin, _steps, _enemies) {
		local best = null;
		local bestScore = 0.0;
		foreach (step in _steps) {
			local tile = step.Tile;
			if (tile.getZoneOfControlCountOtherThan(_entity.getAlliedFactions()) != 0) {
				continue;
			}
			local score = -0.5 * step.AP;
			foreach (enemy in _enemies) {
				if (!enemy.isNonCombatant() && enemy.getMoraleState() != ::Const.MoraleState.Fleeing) {
					local threatTile = enemy.getTile();
					score += tile.getDistanceTo(threatTile) - _origin.getDistanceTo(threatTile);
				}
			}
			if (score > bestScore) {
				bestScore = score;
				best = step;
			}
		}
		return best;
	}

	function toBehaviorScore(_value) {
		return ::Const.AI.Behavior.Score.Attack * ::Math.minf(2.6, _value / 58.0)
			* this.getProperties().BehaviorMult[this.m.ID];
	}

	function onExecute(_entity) {
		local plan = this.m.Plan;
		if (plan == null) {
			return true;
		}
		if (plan.Move != null) {
			return this.executeStep(_entity, plan.Move);
		}
		if (this.m.IsFirstExecuted) {
			this.getAgent().adjustCameraToTarget(plan.Tile);
			this.m.IsFirstExecuted = false;
			return false;
		}

		this.m.Plan = null;
		local skill = plan.Skill;
		if (!skill.isUsableOn(plan.Tile) || this.getActionCost(_entity, skill) > _entity.getActionPoints()) {
			return true;
		}

		local id = skill.getID();
		local isSign = this.m.Signs.find(id) != null;
		if (isSign && !this.canStillCast(_entity, plan)) {
			return true;
		}
		local used = skill.use(plan.Tile);
		if (isSign && used) {
			++this.m.SignsCast;
			this.m.LookForExit = this.m.LookForExit || plan.Escape;
		}
		if (_entity.isAlive() && (!_entity.isHiddenToPlayer() || plan.Tile.IsVisibleForPlayer)) {
			this.getAgent().declareAction();
		}
		local delay = skill.getDelay();
		if (id == "actives.pov_aard" || id == "actives.pov_igni") {
			delay = ::Math.max(delay, 750);
		} else if (id == "actives.pov_bront") {
			delay = ::Math.max(delay, 200 * skill.m.LightningBounceNum + 400);
		} else if (skill.isShowingProjectile() && _entity.getTile().getDistanceTo(plan.Tile) > 1) {
			delay = ::Math.max(delay, 750);
		}
		if (delay > 0) {
			this.getAgent().declareEvaluationDelay(delay);
		}
		return true;
	}

	function canStillCast(_entity, _plan) {
		local id = _plan.Skill.getID();
		if (id == "actives.pov_quen") {
			return !_entity.getSkills().hasSkill("effects.pov_quen");
		}
		if (id == "actives.pov_aard" || id == "actives.pov_igni") {
			local hasEnemy = false;
			foreach (tile in _plan.Skill.getAffectedTiles(_plan.Tile, _entity.getTile())) {
				if (!tile.IsOccupiedByActor) {
					continue;
				}
				local target = tile.getEntity();
				if (::Legends.S.isEntityNullOrDead(target) || !target.isAttackable()) {
					continue;
				}
				if (target.isAlliedWith(_entity)) {
					return false;
				}
				hasEnemy = hasEnemy || tile.IsVisibleForEntity;
			}
			return hasEnemy;
		}
		if (!_plan.Tile.IsOccupiedByActor) {
			return false;
		}
		local target = _plan.Tile.getEntity();
		return !::Legends.S.isEntityNullOrDead(target) && target.isAttackable() && !target.isAlliedWith(_entity)
			&& (id != "actives.pov_axii" || this.scoreAxii(_entity, _entity.getTile(), target) > 0);
	}

	function executeStep(_entity, _step) {
		local navigator = ::Tactical.getNavigator();
		if (this.m.IsFirstExecuted) {
			local origin = _entity.getTile();
			if (!_step.Tile.IsEmpty || origin.getDistanceTo(_step.Tile) != 1
				|| origin.getZoneOfControlCountOtherThan(_entity.getAlliedFactions()) != 0) {
				this.m.HasStepped = true;
				return true;
			}
			local settings = navigator.createSettings();
			settings.ActionPointCosts = _entity.getActionPointCosts();
			settings.FatigueCosts = _entity.getFatigueCosts();
			settings.FatigueCostFactor = 0.0;
			settings.ActionPointCostPerLevel = _entity.getLevelActionPointCost();
			settings.FatigueCostPerLevel = _entity.getLevelFatigueCost();
			settings.MaxLevelDifference = _entity.getMaxTraversibleLevels();
			settings.AllowZoneOfControlPassing = false;
			settings.AlliedFactions = _entity.getAlliedFactions();
			settings.Faction = _entity.getFaction();
			this.m.HasStepped = true;
			this.m.LookForExit = false;
			if (!navigator.findPath(origin, _step.Tile, settings, 0)) {
				return true;
			}
			local move = navigator.getCostForPath(_entity, settings, _entity.getActionPoints(), _entity.getFatigueMax() - _entity.getFatigue());
			if (move.Tiles != 1 || move.End.ID != _step.Tile.ID || move.ActionPointsRequired > _step.AP) {
				return true;
			}
			this.getAgent().adjustCameraToDestination(move.End);
			this.m.IsFirstExecuted = false;
			return false;
		}
		return !navigator.travel(_entity, _entity.getActionPoints(), _entity.getFatigueMax() - _entity.getFatigue());
	}
});
