::TLW.HooksMod.hook("scripts/entity/tactical/humans/legend_peasant_armed_infected", function (q) {
	q.onInit = @(__original) function () {
		__original();
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Low, ::TLW.EnemyMut.Swarm, false);
		::TLW.Chaos.add_mutation_all(this.actor, false);
	}
});
