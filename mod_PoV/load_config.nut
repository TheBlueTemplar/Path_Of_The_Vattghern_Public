// PoV replaces these rosters. Keep the troop groups SSU added to them.
local ssuUndeadGroups = {};
if (::TLW.hasSSU)
{
	foreach (name in ["ZombiesAndGhosts", "ZombiesOrZombiesAndGhosts", "Necromancer", "NecromancerSouthern", "UndeadScourge"])
	{
		ssuUndeadGroups[name] <- [];
		foreach (group in ::Const.World.Spawn[name].Troops)
		{
			local ssuTypes = group.Types.filter(@(_index, _entry) _entry.Type.Script.find("/ssu_") != null);
			if (ssuTypes.len() == 0) continue;

			local ssuGroup = clone group;
			ssuGroup.Types = ssuTypes;
			ssuUndeadGroups[name].push(ssuGroup);
		}
	}
}

::includeFiles(::IO.enumerateFiles("mod_PoV/config"));

foreach (name, groups in ssuUndeadGroups)
{
	::Const.World.Spawn[name].Troops.extend(groups);
}
