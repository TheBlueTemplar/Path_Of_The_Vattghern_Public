::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/refugees_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.BuyPriceMult *= 1.05;
	};
});
