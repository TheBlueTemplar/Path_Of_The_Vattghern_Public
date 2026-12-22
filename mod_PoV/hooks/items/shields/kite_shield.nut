::TLW.HooksMod.hook("scripts/items/shields/kite_shield", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Block = 14;
		this.m.Variants.push(1822);
		this.m.Variants.push(1823);
	}

});

::TLW.HooksMod.hook("scripts/items/shields/faction_kite_shield", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Block = 14;
	}
});
