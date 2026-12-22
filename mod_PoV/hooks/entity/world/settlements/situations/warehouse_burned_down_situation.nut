::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/warehouse_burned_down_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.BuildingPriceMult *= 1.20;
	};
});
