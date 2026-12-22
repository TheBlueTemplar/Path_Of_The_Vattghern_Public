// SSU 9.1 renamed the Rifleman script. The troop entry works with both names.
if ("SsuArquebusier" in ::Const.World.Spawn.Troops)
{
	::TLW.HooksMod.hook(::Const.World.Spawn.Troops.SsuArquebusier.Script, function(q)
	{
		q.onInit = @(__original) function ()
		{
			__original();
			::TLW.MutateEntity.mutate_entity(this.actor, ::TLW.EnemyMutChance.Default, ::TLW.EnemyMut.Ranged, false);
			::TLW.Chaos.add_mutation_all(this.actor, false);
		};
	});
}
