::TLW.HooksMod.hook("scripts/skills/skill", function (q) {

	q.onScheduledTargetHit = @(__original) function (_info)
	{
		if (!("PovStonebreakerBlockBypass" in _info.Properties))
		{
			return __original(_info);
		}

		// Use the attack's saved bonus only while Legends resolves this hit.
		local bypass = this.m.BlockBypass;
		this.m.BlockBypass = ::Math.minf(1.0, bypass + _info.Properties.PovStonebreakerBlockBypass);
		try
		{
			local result = __original(_info);
			this.m.BlockBypass = bypass;
			return result;
		}
		catch (error)
		{
			this.m.BlockBypass = bypass;
			throw error;
		}
	}
});
