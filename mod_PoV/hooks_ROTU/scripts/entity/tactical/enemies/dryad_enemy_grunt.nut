::TLW.HooksMod.hook("scripts/entity/tactical/enemies/dryad_enemy_grunt", function ( q )
{
	q.onInit = @(__original) function ()
	{
		__original();

		local mutations = ::TLW.EnemyMut.Swarm;
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Low, mutations, false);
		::TLW.Chaos.add_mutation_all(this.actor, false, mutations);
	}
});
