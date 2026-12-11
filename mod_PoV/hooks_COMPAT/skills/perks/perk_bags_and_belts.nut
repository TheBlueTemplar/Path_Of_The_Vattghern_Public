::TLW.HooksMod.hook("scripts/skills/perks/perk_bags_and_belts", function ( q ) {

	q.onAdded = @(__original) function()
	{
		__original();
		if (::World.State.getPlayer() != null)
		{
			local actor = this.getContainer().getActor();
			if (actor.getFaction() == this.Const.Faction.Player)
			{
				this.World.State.getPlayer().calculateStashModifier();
			}
		}
	}

	q.onUpdate = @(__original) function(_properties)
	{
		__original(_properties);
		_properties.Modifiers.Stash += 4;
	}

});