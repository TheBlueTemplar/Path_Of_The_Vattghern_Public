::TLW.HooksMod.hook("scripts/entity/tactical/humans/mercenary_ranged", function (q) {
	q.onInit = @(__original) function () {
		__original();
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Default, ::TLW.EnemyMut.All, false);
		::TLW.Chaos.add_mutation_all(this.actor, false);
	}
});
