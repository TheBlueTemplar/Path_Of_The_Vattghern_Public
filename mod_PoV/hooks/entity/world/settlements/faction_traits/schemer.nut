::TLW.HooksMod.hook("scripts/factions/faction", function(q)
{
	q.normalizeRelation = @(__original) function ()
	{
		if (this.getPlayerRelation() <= 50.0 || !this.hasTrait(::Const.FactionTrait.Schemer))
			return __original();

		local decay = this.m.RelationDecayPerDay;
		this.m.RelationDecayPerDay *= 1.30;
		try
		{
			local result = __original();
			this.m.RelationDecayPerDay = decay;
			return result;
		}
		catch (error)
		{
			this.m.RelationDecayPerDay = decay;
			throw error;
		}
	};
});
