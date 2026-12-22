::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/arena_tournament_situation", function(q)
{
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		if(::TLW.PovSituation)
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Able to participate in a special Arena Tournament"
			});
		}
		return ret;
	}

	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.RarityMult *= 1.25;
		_modifiers.BuyPriceMult *= 1.05;
		_modifiers.SellPriceMult *= 1.05;
	};
});