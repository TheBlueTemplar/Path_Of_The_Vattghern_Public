::TLW.HooksMod.hook("scripts/items/legend_armor/named/legend_lindwurm_scale_armor", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Potential = {
			Condition = { min = 75, max = 75 },
			StaminaModifier = { min = 5, max = 5 }
		};
		this.m.Condition = 75;
		this.m.ConditionMax = 75;
		this.m.StaminaModifier = -5;
	}

});

