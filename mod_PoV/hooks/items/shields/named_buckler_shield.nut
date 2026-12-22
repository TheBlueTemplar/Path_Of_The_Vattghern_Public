::TLW.HooksMod.hook("scripts/items/shields/named/named_buckler_shield", function (q) {
	q.updateVariant = @(__original) function ()
	{
		__original();
		if (this.m.Variant != 1)
		{
			return;
		}

		this.m.Sprite = "pov_named_buckler_01";
		this.m.SpriteDamaged = "pov_named_buckler_01_damaged";
		this.m.ShieldDecal = "pov_named_buckler_01_destroyed";
		this.m.IconLarge = "shields/pov_inventory_named_buckler_01.png";
		this.m.Icon = "shields/pov_icon_named_buckler_01.png";
	}
});
