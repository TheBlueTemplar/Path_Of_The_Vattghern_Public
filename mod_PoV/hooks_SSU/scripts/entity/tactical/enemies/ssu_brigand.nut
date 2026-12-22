// Veteran Pirates and Captains both run this base class's onInit.
if ("SsuBrigand" in ::Const.World.Spawn.Troops)
{
	::TLW.HooksMod.hook(::Const.World.Spawn.Troops.SsuBrigand.Script, function(q)
	{
		q.onInit = @(__original) function ()
		{
			__original();
			::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Default, ::TLW.EnemyMut.Melee, false);
			::TLW.Chaos.add_mutation_all(this.actor, false);
		};
	});
}
