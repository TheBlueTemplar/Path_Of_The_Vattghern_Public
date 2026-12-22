::TLW.HooksMod.hook("scripts/items/legend_armor/armor_upgrades/legend_armor_chain_and_mail_upgrade", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.Value = 1500; // down from 3000
		this.m.Condition = 35;
		this.m.ConditionMax = 35;
		this.m.ResolveModifier = 5;
	}

	q.updateTooltip = @() function (_tooltip)
	{
		_tooltip.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Increases enemy targeting priority by [color=%negative%]50%[/color]"
		});
		return _tooltip;
	}

	q.onUpdateProperties = @() function (_properties)
	{
		this.legend_armor_upgrade.onUpdateProperties(_properties);
		_properties.AggroMult *= 1.5;
	}
});

