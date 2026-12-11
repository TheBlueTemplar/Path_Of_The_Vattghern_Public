::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_specialist_musician", function ( q ) {

	q.onAdded = @(__original) function()
	{
		__original();
		if (::World.State.getPlayer() != null)
		{
			local actor = this.getContainer().getActor();
			if (actor.getFaction() == this.Const.Faction.Player)
			{
				this.World.State.getPlayer().calculateHaggleMult();
			}
		}
	}

	q.onUpdate = @(__original) function(_properties)
	{
		__original(_properties);
		_properties.Modifiers.Haggle += 0.0075;
		local item = this.getContainer().getActor().getMainhandItem();
		if (item != null && item.isWeaponType(this.Const.Items.WeaponType.Musical))
			_properties.RangedDefense += 5;
	}

});