::TLW.HooksMod.hook("scripts/skills/actives/legend_magic_missile_skill", function (q) {
	local baseBlockBypass = 0.50;

	q.create = @(__original) function()
	{
		__original();
		this.m.BlockBypass = baseBlockBypass;
	};

	q.onAfterUpdate = @(__original) function (_properties)
	{
		// Legends recalculates its Staff Mastery and Magic Missile perk bonuses here.
		this.m.BlockBypass = 0.0;
		__original(_properties);
		this.m.BlockBypass = ::Math.minf(1.0, baseBlockBypass + this.m.BlockBypass);
	};

	q.getTooltip = @(__original) function ()
	{
		return ::TLW.addBlockBypassTooltip(__original(), this.m.BlockBypass);
	};
});
