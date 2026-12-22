::TLW.HooksMod.hook("scripts/ai/tactical/agents/wardog_agent", function (q) {
	q.onUpdate = @(__original) function ()
	{
		__original();
		local actor = this.getActor();
		// Wolves and warbears also use this agent, so check both faction and breed.
		if (actor == null || actor.getFaction() != ::Const.Faction.PlayerAnimals)
		{
			return;
		}

		local type = actor.getType();
		if (type != ::Const.EntityType.Wardog && type != ::Const.EntityType.ArmoredWardog
			&& type != ::Const.EntityType.Warhound && type != ::Const.EntityType.LegendSighthound
			&& type != ::Const.EntityType.LegendArmoredSighthound)
		{
			return;
		}

		this.m.Properties.EngageFlankingMult = 3.0;
		this.m.Properties.TargetPriorityArmorMult = 0.10;
		this.m.Properties.TargetPriorityFleeingMult = 2.5;
	}
});
