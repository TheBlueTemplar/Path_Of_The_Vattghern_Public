::TLW.HooksMod.hook("scripts/entity/tactical/enemies/dryad_enemy_warrior", function ( q )
{
	q.onInit = @(__original) function ()
	{
		__original();

		local mutations = ::TLW.EnemyMut.Tank;
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Medium, mutations, false);
		::TLW.Chaos.add_mutation_all(this.actor, false, mutations);
	}
});
