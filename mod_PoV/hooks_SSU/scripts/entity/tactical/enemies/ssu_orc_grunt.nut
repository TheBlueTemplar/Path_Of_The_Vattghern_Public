::TLW.HooksMod.hook("scripts/entity/tactical/enemies/ssu_orc_grunt", function ( q )
{
	q.onInit = @(__original) function()
	{
		__original();

		// Corpse Drop
		if (!::MSU.isKindOf(this.actor, "player")) 
		{
			::TLW.CorpseDrop.addCorpseDrop(this.actor, ::TLW.Corpse.OrcYoung);
	  	}

	  	// Enemy Mutation System
		// Second arg (int) reference in Enemy_Mutations.nut, lines 22+
		// Third arg (array) reference in Enemy_Mutation_Arrays.nut, in afterhooks (rest in prev file, bottom)
		::TLW.MutateEntity.mutate_entity(this.actor,::TLW.EnemyMutChance.Medium,::TLW.EnemyMut.OrcGroup,false);


		// Chaos Mutation
		::TLW.Chaos.add_mutation_all(this.actor, false);


	}

});