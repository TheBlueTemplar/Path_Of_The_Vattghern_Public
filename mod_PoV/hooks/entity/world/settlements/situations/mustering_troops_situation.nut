::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/mustering_troops_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.PriceMult *= 1.15 / 1.25;
	};
});
