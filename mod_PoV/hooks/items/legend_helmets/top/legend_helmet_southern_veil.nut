::TLW.HooksMod.hook("scripts/items/legend_helmets/top/legend_helmet_southern_veil", function (q) {

	q.updateVariant = @(__original) function ()
	{
		__original();
		if (this.m.Variant == 7)
		{
			this.m.Sprite = "pov_southern_veil_blue";
			this.m.SpriteDamaged = "pov_southern_veil_blue_damaged";
			this.m.SpriteCorpse = "pov_southern_veil_blue_dead";
		}
	}
});
