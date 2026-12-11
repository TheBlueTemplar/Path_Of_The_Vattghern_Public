::TLW.HooksMod.hook("scripts/entity/tactical/enemies/kraken", function (q)
{
	q.onInit = @(__original) function ()
	{
		__original();
		this.m.Skills.add(this.new("scripts/skills/racial/pov_kraken_racial"));
	};
});
