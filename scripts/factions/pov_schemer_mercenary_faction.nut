this.pov_schemer_mercenary_faction <- this.inherit("scripts/factions/faction", {
	m = {},

	function create()
	{
		this.faction.create();
		this.m.Base = "world_base_07";
		this.m.TacticalBase = "bust_base_bandits";
		this.m.CombatMusic = this.Const.Music.BanditTracks;
		this.m.PlayerRelation = 0.0;
		this.m.IsHidden = true;
		this.m.IsRelationDecaying = false;
	}

	function getPatronID()
	{
		return this.getFlags().getAsInt("PovSchemerPatron");
	}

	function refreshAllies(_patron, _towns)
	{
		local allies = [this.getID(), _patron.getID()];
		foreach (town in _towns)
		{
			local factions = town.getFactions();
			if (factions.len() > 0 && factions[0] > 2 && allies.find(factions[0]) == null)
				allies.push(factions[0]);
		}

		foreach (id in this.m.Allies)
		{
			if (id == this.getID() || allies.find(id) != null) continue;
			local formerAlly = this.World.FactionManager.getFaction(id);
			if (formerAlly != null) formerAlly.removeAlly(this.getID());
		}
		this.m.Allies = allies;

		foreach (id in allies)
		{
			if (id != this.getID()) this.World.FactionManager.getFaction(id).addAlly(this.getID());
		}
	}

	function removeUnit(_unit)
	{
		if (this.getUnits().find(_unit) != null)
			this.getFlags().set("PovSchemerCooldownUntil", this.Time.getVirtualTimeF() + this.World.getTime().SecondsPerDay * this.Math.rand(5, 7));
		this.faction.removeUnit(_unit);
	}
});
