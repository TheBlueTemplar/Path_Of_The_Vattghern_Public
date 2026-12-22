local function getPatronTowns(_patron)
{
	local towns = [];
	foreach (town in _patron.getSettlements())
	{
		if (::MSU.isNull(town)) continue;
		local owner = town.getOwner();
		if (!::MSU.isNull(owner) && owner.getID() == _patron.getID() && town.isAlive())
			towns.push(town);
	}
	return towns;
}

local function getDailyChance(_day, _difficulty)
{
	return 10 + ::Math.min(375, _day) / 25 + [0, 2, 4, 8][_difficulty];
}

local function findCompanyFaction(_factions, _patronID)
{
	foreach (faction in _factions)
	{
		if (faction != null && "getPatronID" in faction && faction.getPatronID() == _patronID)
			return faction;
	}
	return null;
}

local function spawnCompany(_company, _home, _day, _difficulty)
{
	local strength = ::World.State.getPlayer().getStrength();
	local scale = ::Math.maxf(0.5, 0.6 * ::Math.pow(0.01 * strength, 0.9));
	scale = ::Math.minf(4.0, scale + ::Math.minf(1.0, _day * 0.01)) * ::Const.Difficulty.EnemyMult[_difficulty];
	local resources = (::Math.rand(60, 90) + 10) * scale * ::Const.World.Scaling.getDistanceScaling(_home.getTile(), true);
	local names = ::Const.Strings.MercenaryCompanyNames;
	local party = _company.spawnEntity(_home.getTile(), names[::Math.rand(0, names.len() - 1)],
		false, ::Const.World.Spawn.HostileMercenaries, resources);
	party.getSprite("banner").setBrush(_home.getBanner());
	party.setFootprintType(::Const.World.FootprintsType.Brigands);
	party.setDescription("A hired mercenary company that answers only to its patron.");
	party.getFlags().set("IsMercenaries", true);
	party.getFlags().set("IsRandomlySpawned", true);
	party.getFlags().set("PovSchemerHome", _home.getID());
	party.getFlags().set("PovSchemerReturnAt", ::Time.getVirtualTimeF() + ::World.getTime().SecondsPerDay * ::Math.rand(5, 7));
	party.getLoot().Money = ::Math.rand(55, 225);
	party.getLoot().ArmorParts = ::Math.rand(1, 11);
	party.getLoot().Medicine = ::Math.rand(0, 3);
	party.getLoot().Ammo = ::Math.rand(0, 20);

	local roam = ::new("scripts/ai/world/orders/roam_order");
	roam.setPivot(_home);
	roam.setAllTerrainAvailable();
	roam.setTerrain(::Const.World.TerrainType.Ocean, false);
	roam.setTerrain(::Const.World.TerrainType.Shore, false);
	roam.setMinRange(1);
	roam.setMaxRange(9);
	party.getController().addOrder(roam);
}

// Legends replaces update when the faction manager is instantiated.
::mods_hookNewObject("factions/faction_manager", function(o)
{
	local update = o.update;
	o.update = function (_ignoreDelay = false)
	{
		local result = update.call(this, _ignoreDelay);
		if (_ignoreDelay || !("State" in ::World) || ::World.State == null || ::World.State.getPlayer() == null)
			return result;

		local day = ::World.getTime().Days;
		if (day < 1 || ::World.Flags.getAsInt("PovSchemerCompaniesLastDay") == day) return result;
		::World.Flags.set("PovSchemerCompaniesLastDay", day);
		local difficulty = ::World.Assets.getCombatDifficulty();
		foreach (patron in clone this.m.Factions)
		{
			if (patron == null || !patron.hasTrait(::Const.FactionTrait.Schemer)) continue;
			local towns = getPatronTowns(patron);
			local company = findCompanyFaction(this.m.Factions, patron.getID());
			if (company != null)
			{
				company.refreshAllies(patron, towns);
				if (company.getUnits().len() > 0 || ::Time.getVirtualTimeF() < company.getFlags().getAsFloat("PovSchemerCooldownUntil"))
					continue;
			}

			if (towns.len() == 0 || ::Math.rand(1, 100) > getDailyChance(day, difficulty)) continue;
			if (company == null)
			{
				company = ::new("scripts/factions/pov_schemer_mercenary_faction");
				company.setID(this.m.Factions.len());
				// The stock mercenary tooltip uses this faction's name and banner for "Hired by".
				company.setName(patron.getName());
				company.setBanner(patron.getBanner());
				company.getFlags().set("PovSchemerPatron", patron.getID());
				this.m.Factions.push(company);
				company.refreshAllies(patron, towns);
			}
			spawnCompany(company, towns[::Math.rand(0, towns.len() - 1)], day, difficulty);
		}
		return result;
	};
});

::TLW.HooksMod.hook("scripts/entity/world/party", function(q)
{
	q.onUpdate = @(__original) function ()
	{
		local flags = this.getFlags();
		if (flags.has("PovSchemerReturnAt") && !this.isInCombat() && this.isAlive())
		{
			local now = ::Time.getVirtualTimeF();
			if (now >= flags.getAsFloat("PovSchemerReturnAt"))
			{
				local controller = this.getController();
				if (!flags.get("PovSchemerReturning"))
				{
					local manager = ::World.FactionManager;
					local company = manager.getFaction(this.getFaction());
					local patron = manager.getFaction(company.getPatronID());
					local towns = getPatronTowns(patron);
					local home = null;
					local distance = 9000;
					local oldHome = flags.getAsInt("PovSchemerHome");
					foreach (town in towns)
					{
						local here = town.getID() == oldHome ? -1 : town.getTile().getDistanceTo(this.getTile());
						if (here >= distance) continue;
						home = town;
						distance = here;
					}

					controller.clearOrders();
					controller.getBehavior(::Const.World.AI.Behavior.ID.Attack).setEnabled(false);
					this.setPath(null);
					if (home != null)
					{
						local move = ::new("scripts/ai/world/orders/move_order");
						move.setDestination(home.getTile());
						controller.addOrder(move);
					}
					controller.addOrder(::new("scripts/ai/world/orders/despawn_order"));
					flags.set("PovSchemerReturning", true);
				}
				else if (!controller.hasOrders() || now >= flags.getAsFloat("PovSchemerReturnAt") + ::World.getTime().SecondsPerDay * 3)
				{
					// A besieged or unreachable home must not strand the house's only company.
					this.fadeOutAndDie();
					return;
				}
			}
		}
		return __original();
	};
});
