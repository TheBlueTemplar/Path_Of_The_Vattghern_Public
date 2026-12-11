::TLW.HooksMod.hook("scripts/items/weapons/named/legend_named_sling", function (q)
{
	q.create = @(__original) function ()
	{
		__original();
		this.m.RegularDamageMax -= 5;
		this.m.DirectDamageAdd -= 0.05;
		this.m.ArmorDamageMult -= 0.05;
		this.m.AdditionalAccuracy -= 5;
	};
});
