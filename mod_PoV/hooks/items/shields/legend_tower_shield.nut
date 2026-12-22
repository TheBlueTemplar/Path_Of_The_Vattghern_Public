::TLW.HooksMod.hook("scripts/items/shields/legend_tower_shield", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Block = 18;
		this.m.Variants.push(1822);
		this.m.Variants.push(1823);
	}

});

::TLW.HooksMod.hook("scripts/items/shields/legend_faction_tower_shield", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Block = 18;
	}
});
