::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/disappearing_villagers_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.RarityMult *= 1.15 / 1.10;
	};
});
