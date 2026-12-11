::TLW.HooksMod.hook("scripts/skills/perks/perk_pathfinder", function ( q ) {

	q.onUpdate = @(__original) function(_properties)
	{
		__original(_properties);
		_properties.Modifiers.Terrain.Swamp += 0.0075;
		_properties.Modifiers.Terrain.Hills += 0.0075;
		_properties.Modifiers.Terrain.Forest += 0.0075;
		_properties.Modifiers.Terrain.SnowyForest += 0.0075;
		_properties.Modifiers.Terrain.LeaveForest += 0.0075;
		_properties.Modifiers.Terrain.AutumnForest += 0.0075;
		_properties.Modifiers.Terrain.Mountains += 0.0075;
		_properties.Modifiers.Terrain.Snow += 0.0075;
		_properties.Modifiers.Terrain.Badlands += 0.0075;
		_properties.Modifiers.Terrain.Desert += 0.0075;
	}

});