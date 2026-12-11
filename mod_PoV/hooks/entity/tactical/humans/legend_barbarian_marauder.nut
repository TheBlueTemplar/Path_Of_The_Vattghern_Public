::TLW.HooksMod.hook("scripts/entity/tactical/humans/legend_barbarian_marauder", function (q) {
	q.onInit = @(__original) function () {
		__original();
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Medium, ::TLW.EnemyMut.MeleeNorth, false);
		::TLW.Chaos.add_mutation_all(this.actor, false);
	}
});
