::TLW.HooksMod.hook("scripts/entity/tactical/player", function(q)
{
	q.getHiringCost = @(__original) function ()
	{
		local price = __original();
		local traits = ::TLW.FactionTraits;
		return traits.townHas(traits.currentTown(), ::Const.FactionTrait.Warmonger) ? ::Math.round(price * 0.90) : price;
	};

	q.getTryoutCost = @(__original) function ()
	{
		local price = __original();
		local traits = ::TLW.FactionTraits;
		return traits.townHas(traits.currentTown(), ::Const.FactionTrait.Warmonger) ? ::Math.round(price * 0.90) : price;
	};
});
