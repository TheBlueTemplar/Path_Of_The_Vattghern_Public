::TLW.HooksMod.hook("scripts/items/legend_armor/legend_armor_tabard", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Variants.push(1822);
		this.m.Variants.push(1823);
	}

	q.updateVariant = @(__original) function ()
	{
		__original();
		local variant = this.m.Variant;
		if (variant == 1822 || variant == 1823)
		{
			this.m.Icon = "legend_armor/icon_tabard_" + variant + ".png";
			this.m.IconLarge = this.m.Icon;
			this.m.OverlayIcon = this.m.Icon;
			this.m.OverlayIconLarge = "legend_armor/inventory_tabard_" + variant + ".png";
		}
	}

});

