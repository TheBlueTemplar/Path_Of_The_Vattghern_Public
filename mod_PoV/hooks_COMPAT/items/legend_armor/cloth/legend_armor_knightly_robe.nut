::TLW.HooksMod.hook("scripts/items/legend_armor/cloth/legend_armor_knightly_robe", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Condition = 60;
		this.m.ConditionMax = 60;
		this.m.StaminaModifier = -2;
		this.m.Value = 925;
	}
});
