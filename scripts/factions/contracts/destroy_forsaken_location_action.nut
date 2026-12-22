this.destroy_forsaken_location_action <- this.inherit("scripts/factions/faction_action", {
	m = {
		Target = null
	},
	function create()
	{
		this.m.ID = "destroy_forsaken_location_action";
		this.m.Cooldown = this.World.getTime().SecondsPerDay * 35;
		this.m.IsStartingOnCooldown = false;
		this.m.IsSettlementsRequired = true;
		this.faction_action.create();
	}

	function onUpdate( _faction )
	{
		/*if (!_faction.isReadyForContract())
		{
			return;
		}*/

		if (!_faction.isReadyForContract(this.Const.Contracts.ContractCategoryMap.destroy_forsaken_location_contract)
			|| ::TLW.hasVattghernContract(_faction.getSettlements()[0]))
		{
			return;
		}

		if (_faction.getSettlements()[0].isIsolated())
		{
			return;
		}

		// Only on (half) pro renown
		if (this.World.Assets.getBusinessReputation() < 525)
		{
			return;
		}

		// Check if vattghern is in party
		local brothers = this.World.getPlayerRoster().getAll();
		local vattghern_candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.pov_witcher") || bro.getSkills().hasSkill("trait.pov_old_vattghern"))
			{
				vattghern_candidates.push(bro);
			}
		}

		if (vattghern_candidates.len() == 0)
		{
			return;
		}

		if (this.World.getTime().Days <= 10 && this.Math.rand(1, 100) < 50 || this.Math.rand(1, 100) > 30)
		{
			return;
		}

		local myTile = _faction.getSettlements()[0].getTile();
		this.m.Target = null;
		local undead = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Bandits).getSettlements();

		foreach( b in undead )
		{
			if (myTile.getDistanceTo(b.getTile()) < 28 && (b.getTypeID() == "location.pov_bandit_ruins"))
			{
				this.m.Target = b;
				break;
			}
		}

		if (this.m.Target == null)
		{
			return;
		}

		// Default 1, I want 2
		this.m.Score = 2;
	}

	function onClear()
	{
	}

	function onExecute( _faction )
	{
		local home = _faction.getSettlements()[0];
		if (::TLW.hasVattghernContract(home)) return;

		local contract = this.new("scripts/contracts/contracts/destroy_forsaken_location_contract");
		contract.setFaction(_faction.getID());
		contract.setHome(home);
		contract.setEmployerID(_faction.getRandomCharacter().getID());
		this.World.Contracts.addContract(contract);
	}

});

