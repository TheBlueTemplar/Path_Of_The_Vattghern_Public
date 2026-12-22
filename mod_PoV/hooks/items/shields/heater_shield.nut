::TLW.HooksMod.hook("scripts/items/shields/heater_shield", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Block = 12;
		this.m.Variants.push(1822);
		this.m.Variants.push(1823);
	}

});

::TLW.HooksMod.hook("scripts/items/shields/faction_heater_shield", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Block = 12;
	}
});
