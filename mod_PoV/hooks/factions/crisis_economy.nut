::TLW.CrisisEconomy <- {
	RecoveryFlag = "PovCrisisRecoveryUntil",
	Neutral = { Buy = 1.0, Sell = 1.0, Stock = 1.0, Services = 1.0, Recruits = 1.0 },
	Crisis = { Buy = 1.10, Sell = 0.90, Stock = 0.85, Services = 1.20, Recruits = 1.15,
		Name = "Crisis Economy", Icon = "ui/settlement_status/pov_crisis_economy.png",
		Description = "War and hardship spare few, even far from the fighting. Caravans stand idle, market stalls grow bare, and people fear what the next day will bring. With work drying up, more are willing to take a mercenary's pay." },
	Recovery = { Buy = 0.90, Sell = 1.10, Stock = 1.15, Services = 0.80, Recruits = 0.85,
		Name = "Post-Crisis Recovery", Icon = "ui/settlement_status/pov_crisis_recovery.png",
		Description = "The roads are open again, caravans are rolling, and the taverns ring with celebration. People feel safe enough to return to their old trades. The future looks bright... for now." },

	function getRecoveryEnd()
	{
		return "Flags" in ::World && ::World.Flags != null && ::World.Flags.has(this.RecoveryFlag)
			? ::World.Flags.get(this.RecoveryFlag) : 0;
	},

	function getRates()
	{
		if ("FactionManager" in ::World && ::World.FactionManager != null && ::World.FactionManager.isGreaterEvil())
			return this.Crisis;
		return this.getRecoveryEnd() > ::Time.getVirtualTimeF() ? this.Recovery : this.Neutral;
	}
};

::TLW.HooksMod.hook("scripts/factions/faction_manager", function(q)
{
	q.updateGreaterEvil = @(__original) function ()
	{
		local wasLive = this.isGreaterEvil();
		__original();

		local isLive = this.isGreaterEvil();
		local economy = ::TLW.CrisisEconomy;
		local recoveryEnd = economy.getRecoveryEnd();
		if (wasLive && !isLive)
		{
			::World.Flags.set(economy.RecoveryFlag, this.Time.getVirtualTimeF() + 3 * this.World.getTime().SecondsPerDay);
		}
		else if ((!wasLive && isLive) || (!isLive && recoveryEnd > 0 && recoveryEnd <= this.Time.getVirtualTimeF()))
		{
			::World.Flags.set(economy.RecoveryFlag, 0);
		}
		else
		{
			return;
		}

		foreach (town in this.World.EntityManager.getSettlements())
		{
			town.resetShop();
			town.resetRoster(true);
		}
	};
});

local function withModifier(_modifiers, _field, _rate, _action)
{
	if (_rate == 1.0) return _action();
	local previous = _modifiers[_field];
	_modifiers[_field] *= _rate;
	try
	{
		local result = _action();
		_modifiers[_field] = previous;
		return result;
	}
	catch (error)
	{
		_modifiers[_field] = previous;
		throw error;
	}
}

::TLW.HooksMod.hook("scripts/entity/world/settlement", function(q)
{
	q.updateRoster = @(__original) function (_force = false)
	{
		return withModifier(this.getModifiers(), "RecruitsMult", ::TLW.CrisisEconomy.getRates().Recruits,
			@() __original(_force));
	};
});

::TLW.HooksMod.hook("scripts/entity/world/settlements/buildings/building", function(q)
{
	q.addStock = @(__original) function (_list, _stash, _priceMult, _allowDamaged = false, _offBookDeal = false)
	{
		return withModifier(this.getSettlement().getModifiers(), "RarityMult", ::TLW.CrisisEconomy.getRates().Stock,
			@() __original(_list, _stash, _priceMult, _allowDamaged, _offBookDeal));
	};
});
