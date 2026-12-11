::TLW.HooksMod.hook("scripts/items/legend_armor/legendary/legend_skin_armor", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Potential = {
			Condition = { min = 110, max = 110 },
			StaminaModifier = { min = 6, max = 6 }
		};
		this.m.Condition = 110;
		this.m.ConditionMax = 110;
		this.m.StaminaModifier = -6;
	}

});

