::TLW.HooksMod.hook("scripts/entity/tactical/enemies/ratorge", function ( q )
{
	q.onInit = @(__original) function ()
	{
		__original();

		// The armored Rat Ogre rolls in its own hook.
		if (this.m.Type == this.Const.EntityType.RatOrgeArmored) return;

		local mutations = ::TLW.EnemyMut.Melee;
		::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Default, mutations, false);
		::TLW.Chaos.add_mutation_all(this.actor, false, mutations);
	}
});
