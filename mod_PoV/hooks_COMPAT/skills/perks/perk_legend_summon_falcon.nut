::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_summon_falcon", function ( q ) {

	q.onUpdate = @(__original) function(_properties)
	{
		__original(_properties);
		_properties.Modifiers.Scout += 0.10;
	}

});