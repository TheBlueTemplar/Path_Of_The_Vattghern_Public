local dogStats = {
	Wardog = { Hitpoints = 60, ActionPoints = 12, Stamina = 130, Bravery = 35, MeleeSkill = 55, MeleeDefense = 22, RangedDefense = 22, Initiative = 130 },
	LegendSighthound = { Hitpoints = 50, ActionPoints = 13, Stamina = 150, Bravery = 40, MeleeSkill = 50, MeleeDefense = 26, RangedDefense = 22, Initiative = 140 },
	Warhound = { Hitpoints = 80, ActionPoints = 11, Stamina = 140, Bravery = 50, MeleeSkill = 60, MeleeDefense = 18, RangedDefense = 16, Initiative = 115 }
};

foreach (breed, stats in dogStats)
{
	foreach (key, value in stats)
	{
		::Const.Tactical.Actor[breed][key] = value;
	}
}
