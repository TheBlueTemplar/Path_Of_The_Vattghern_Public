::TLW.HooksMod.hook("scripts/contracts/contract", function(q)
{
	q.getPaymentMult = @(__original) function ()
	{
		local rate = __original();
		local traits = ::TLW.FactionTraits;
		local sheriff = ::Const.FactionTrait.Sheriff;
		if (traits.townHas(this.getHome(), sheriff)) return rate * 1.15;
		return traits.has(::World.FactionManager.getFaction(this.getFaction()), sheriff) ? rate * 1.15 : rate;
	};
});
