local battleXPMult = 1.0;
local killXPVictim = null;
local killXPMult = 1.0;

::TLW.HooksMod.hook("scripts/states/tactical_state", function (q)
{
	q.init = @(__original) function ()
	{
		battleXPMult = 1.0;
		__original();
	};

	q.turnsequencebar_onNextRound = @(__original) function (_round)
	{
		if (_round == 1 && !this.isScenarioMode())
		{
			local deployed = 0;
			foreach (bro in ::World.getPlayerRoster().getAll())
			{
				if (bro.isPlacedOnMap() && !bro.isGuest()) ++deployed;
			}

			if (deployed > 0)
			{
				local rates = ::Const.Difficulty.BattleXPByDeployedBrothers;
				battleXPMult = rates[::Math.min(deployed, rates.len()) - 1];
			}
		}

		__original(_round);
	};
});

::TLW.HooksMod.hookTree("scripts/entity/tactical/actor", function (q)
{
	if (!q.contains("onActorKilled")) return;

	q.onActorKilled = @(__original) function (_actor, _tile, _skill)
	{
		local faction = this.getFaction();
		if (_actor == killXPVictim || (faction != ::Const.Faction.Player && faction != ::Const.Faction.PlayerAnimals))
			return __original(_actor, _tile, _skill);

		local multiplier = battleXPMult;
		if (!this.isAlliedWith(_actor))
		{
			local flags = _actor.getFlags();
			// Some mutations set the undead combat flag on a human without changing its actor class.
			local isHuman = ::MSU.isKindOf(_actor, "human") || ::MSU.isKindOf(_actor, "player");
			if (isHuman && !_actor.isResurrected() && "Assets" in ::World && ::World.Assets != null)
				multiplier *= ::Const.Difficulty.HumanBattleXPMult[::World.Assets.getCombatDifficulty()];
			if (::Const.EntityType.getDefaultFaction(_actor.getType()) == ::Const.FactionType.Beasts)
				multiplier *= ::Const.Difficulty.BeastBattleXPMult;
			if (flags.has("mutant"))
				multiplier *= ::Const.Difficulty.MutantBattleXPMult;
		}

		// Kill handlers pay out immediately, including when a companion lands the kill.
		local previousVictim = killXPVictim;
		local previousMultiplier = killXPMult;
		killXPVictim = _actor;
		killXPMult = multiplier;
		try
		{
			local result = __original(_actor, _tile, _skill);
			killXPVictim = previousVictim;
			killXPMult = previousMultiplier;
			return result;
		}
		catch (error)
		{
			killXPVictim = previousVictim;
			killXPMult = previousMultiplier;
			throw error;
		}
	};
});

local calculateExperienceOnKill = ::Legends.Player.calculateExperienceOnKill;
::Legends.Player.calculateExperienceOnKill = function (_bro, _xp, _scale = true)
{
	local xp = calculateExperienceOnKill(_bro, _xp, _scale);
	return killXPMult == 1.0 ? xp : xp * killXPMult;
};
