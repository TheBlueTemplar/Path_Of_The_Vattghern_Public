::TLW.HooksMod.hook("scripts/entity/tactical/enemies/ssu_necro_ghost_praetorian_boss_fragment", function ( q )
{
	q.onInit = @(__original) function()
	{
		__original()

		// Additional Flags
		if (!this.actor.getFlags().has("ghost"))
		this.actor.getFlags().add("ghost")

	}

});