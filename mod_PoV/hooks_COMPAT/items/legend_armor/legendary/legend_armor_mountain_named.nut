::TLW.HooksMod.hook("scripts/items/legend_armor/legendary/legend_armor_mountain_named", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Potential = {
			Condition = { min = 275, max = 275 },
			StaminaModifier = { min = 26, max = 26 }
		};
		this.m.Condition = 275;
		this.m.ConditionMax = 275;
		this.m.StaminaModifier = -26;
	}

});

