// For Adding new entites, also check global.nut and relevant faction.nut

// MERCENARY FACTION
::Const.World.Spawn.Troops.PovMercenaryGunner <- {
	ID = this.Const.EntityType.PovMercenaryGunner,
	Variant = 1, // slight increase to champ chance
	Strength = 30,
	Cost = 30,
	Row = 2,
	Script = "scripts/entity/tactical/humans/pov_mercenary_gunner",
	NameList = ::Const.Strings.BanditLeaderNames,
	TitleList = null
};

::Const.World.Spawn.Troops.PovHiredBlade <- {
	ID = this.Const.EntityType.PovHiredBlade,
	Variant = 2, // slight increase to champ chance, def2
	Strength = 45,
	Cost = 45,
	Row = 0,
	Script = "scripts/entity/tactical/humans/pov_hired_blade",
	NameList = ::Const.Strings.BanditLeaderNames,
	TitleList = null
};

::Const.World.Spawn.Troops.PovHeadhunter <- {
	ID = this.Const.EntityType.PovHeadhunter,
	Variant = 2, // slight increase to champ chance, def2
	Strength = 45,
	Cost = 45,
	Row = 2,
	Script = "scripts/entity/tactical/humans/pov_headhunter",
	NameList = ::Const.Strings.BanditLeaderNames,
	TitleList = null
};

::Const.World.Spawn.Troops.PovHiredGun <- {
	ID = this.Const.EntityType.PovHiredGun,
	Variant = 2, // slight increase to champ chance, def2
	Strength = 45,
	Cost = 45,
	Row = 1,
	Script = "scripts/entity/tactical/humans/pov_hired_gun",
	NameList = ::Const.Strings.BanditLeaderNames,
	TitleList = null
};

::Const.World.Spawn.Troops.PovCompanyLeader <- {
	ID = this.Const.EntityType.PovCompanyLeader,
	Variant = 5, // slight increase to champ chance, def5
	Strength = 60,
	Cost = 60,
	Row = 0,
	Script = "scripts/entity/tactical/humans/pov_company_leader",
	NameList = ::Const.Strings.KnightNames,
	TitleList = ::Const.Strings.HedgeKnightTitles
};

::Const.World.Spawn.Troops.PovRogueVattghern <- {
	ID = this.Const.EntityType.PovRogueVattghern,
	Variant = 255, // always a champ :)
	Strength = 90,
	Cost = 90,
	Row = 0,
	Script = "scripts/entity/tactical/humans/pov_rogue_vattghern",
	NameList = ::Const.Strings.PovVattghernNames,
	TitleList = ::Const.Strings.PovVattghernTitles
};

::Const.World.Spawn.Troops.PovSpikedWarhound <- {
	ID = this.Const.EntityType.Warhound,
	Variant = 0,
	Strength = 12,
	Cost = 12,
	Row = 0,
	Script = "scripts/entity/tactical/pov_spiked_warhound"
};

::Const.World.Spawn.Troops.PovSpikeArmoredWardog <- {
	ID = this.Const.EntityType.Wardog,
	Variant = 0,
	Strength = 12,
	Cost = 12,
	Row = 0,
	Script = "scripts/entity/tactical/pov_spike_armored_wardog"
};

// NOBLE/MILITARY FACTION
::Const.World.Spawn.Troops.PovHeavyArmoredWardog <- {
	ID = this.Const.EntityType.Wardog,
	Variant = 0,
	Strength = 9,
	Cost = 8,
	Row = 0,
	Script = "scripts/entity/tactical/pov_heavy_armored_wardog"
};

::Const.World.Spawn.Troops.PovNobleSeer <- {
	ID = this.Const.EntityType.PovNobleSeer,
	Variant = 2, //def 2 -> increases champ chance
	Strength = 85,
	Cost = 85,
	Row = 3,
	Script = "scripts/entity/tactical/humans/pov_noble_seer",
	NameList = ::Const.Strings.PovWizardNames,
	TitleList = ::Const.Strings.PovWizardTitles
};

::Const.World.Spawn.Troops.PovGunnerKnight <- {
	ID = this.Const.EntityType.PovGunnerKnight,
	Variant = 3, //def 3 -> increases champ chance
	Strength = 85,
	Cost = 85,
	Row = 2,
	Script = "scripts/entity/tactical/humans/pov_noble_gunner_knight",
	NameList = ::Const.Strings.KnightNames,
	TitleList = ::Const.Strings.HedgeKnightTitles
};

// BANDIT FACTION
::Const.World.Spawn.Troops.PovBanditGunner <- {
	ID = this.Const.EntityType.PovBanditGunner,
	Variant = 0,
	Strength = 25,
	Cost = 25,
	Row = 2,
	Script = "scripts/entity/tactical/enemies/pov_bandit_gunner",
	NameList = ::Const.Strings.BanditLeaderNames,
	TitleList = null
};

::Const.World.Spawn.Troops.PovBrigandBrawler <- {
	ID = this.Const.EntityType.PovBrigandBrawler,
	Variant = 0,
	Strength = 30,
	Cost = 26,
	Row = 0,
	Script = "scripts/entity/tactical/enemies/pov_brigand_brawler",
	TitleList = null
};

::Const.World.Spawn.Troops.PovPunchMonk <- {
	ID = this.Const.EntityType.PovPunchMonk,
	Variant = 0,
	Strength = 38,
	Cost = 34,
	Row = 0,
	Script = "scripts/entity/tactical/enemies/pov_punch_monk",
	TitleList = null
};

::Const.World.Spawn.Troops.PovRogueSeer <- {
	ID = this.Const.EntityType.PovRogueSeer,
	Variant = 2, //def 2 -> increases champ chance
	Strength = 75,
	Cost = 75,
	Row = 3,
	Script = "scripts/entity/tactical/humans/pov_rogue_seer",
	NameList = ::Const.Strings.PovWizardNames,
	TitleList = ::Const.Strings.PovWizardTitles
};

// MUTANT SUB-FACTION
::Const.World.Spawn.Troops.PovForsaken <- {
	ID = this.Const.EntityType.PovForsaken,
	Variant = 0,
	Strength = 60,
	Cost = 50,
	Row = 0,
	Script = "scripts/entity/tactical/humans/pov_forsaken",
	NameList = ::Const.Strings.ForsakenNames,
	TitleList = ::Const.Strings.ForsakenTitles
};

::Const.World.Spawn.Troops.PovForsaken_High <- {
	ID = this.Const.EntityType.PovForsaken_High,
	Variant = 100, // almost guarantees champion spawn
	Strength = 85,
	Cost = 75,
	Row = 0,
	Script = "scripts/entity/tactical/humans/pov_forsaken_high",
	NameList = ::Const.Strings.ForsakenNames,
	TitleList = ::Const.Strings.ForsakenTitles
};

::Const.World.Spawn.Troops.PovForsaken_Boss <- {
	ID = this.Const.EntityType.PovForsaken_Boss,
	Variant = 255, // guarantees champion spawn (Needs to be 255 if for Fixed Spawn?)
	Strength = 120,
	Cost = 100,
	Row = 0,
	Script = "scripts/entity/tactical/humans/pov_forsaken_boss",
	NameList = ::Const.Strings.ForsakenBossNames,
	TitleList = ::Const.Strings.ForsakenBossTitles
};


// GHOST SUB - FACTION
::Const.World.Spawn.Troops.SwordGhost <- {
	ID = this.Const.EntityType.SwordGhost,
	Variant = 2,//def2
	Strength = 45,
	Cost = 35,
	Row = 2,
	Script = "scripts/entity/tactical/enemies/pov_sword_ghost",
	NameList = ::Const.Strings.PovGhostNames,
	TitleList = null
};

// 0,55,45
::Const.World.Spawn.Troops.ArmorGhost <- {
	ID = this.Const.EntityType.ArmorGhost,
	Variant = 3,//def3
	Strength = 60,
	Cost = 45,
	Row = 1,
	Script = "scripts/entity/tactical/enemies/pov_armor_ghost",
	NameList = ::Const.Strings.PovArmorGhostNames,
	TitleList = null
};

// 0,20,15
::Const.World.Spawn.Troops.PossessedBanditRaider <- {
	ID = this.Const.EntityType.PossessedBanditRaider,
	Variant = 0,
	Strength = 20,
	Cost = 15,
	Row = 1,
	Script = "scripts/entity/tactical/enemies/pov_possessed_bandit_raider"
};

// 0,23,16
::Const.World.Spawn.Troops.PossessedFootman <- {
	ID = this.Const.EntityType.PossessedFootman,
	Variant = 0,
	Strength = 23,
	Cost = 16,
	Row = 1,
	Script = "scripts/entity/tactical/humans/pov_possessed_footman"
};

// 0,25,18
::Const.World.Spawn.Troops.PossessedBillman <- {
	ID = this.Const.EntityType.PossessedBillman,
	Variant = 0,
	Strength = 25,
	Cost = 18,
	Row = 2,
	Script = "scripts/entity/tactical/humans/pov_possessed_billman"
};

// 0,30,25
::Const.World.Spawn.Troops.PossessedArbalester <- {
	ID = this.Const.EntityType.PossessedArbalester,
	Variant = 0,
	Strength = 30,
	Cost = 25,
	Row = 3,
	Script = "scripts/entity/tactical/humans/pov_possessed_arbalester"
};

// 0,70,55
::Const.World.Spawn.Troops.PossessedGreatsword <- {
	ID = this.Const.EntityType.PossessedGreatsword,
	Variant = 0,
	Strength = 70,
	Cost = 55,
	Row = 1,
	Script = "scripts/entity/tactical/humans/pov_possessed_greatsword"
};

// 0,70,55
::Const.World.Spawn.Troops.PossessedMercenary <- {
	ID = this.Const.EntityType.PossessedMercenary,
	Variant = 0,
	Strength = 40,
	Cost = 28,
	Row = 1,
	Script = "scripts/entity/tactical/humans/pov_possessed_mercenary"
};

// 0,70,55
::Const.World.Spawn.Troops.PossessedWitchhunter <- {
	ID = this.Const.EntityType.PossessedWitchhunter,
	Variant = 0,
	Strength = 40,
	Cost = 28,
	Row = 3,
	Script = "scripts/entity/tactical/humans/pov_possessed_witchhunter"
};

/*
::Const.World.Spawn.Troops.LesserFleshGolem <- {
	ID = this.Const.EntityType.LesserFleshGolem,
	Variant = 1,
	Strength = 15,
	Cost = 20,
	Row = 1,
	Script = "scripts/entity/tactical/enemies/lesser_flesh_golem"
};

::Const.World.Spawn.Troops.GreaterFleshGolem <- {
	ID = this.Const.EntityType.GreaterFleshGolem,
	Variant = 1,
	Strength = 40,
	Cost = 50,
	Row = 1,
	Script = "scripts/entity/tactical/enemies/greater_flesh_golem"
};

::Const.World.Spawn.Troops.FaultFinder <- {
	ID = this.Const.EntityType.FaultFinder,
	Variant = 1,
	Strength = 40,
	Cost = 40,
	Row = 2,
	Script = "scripts/entity/tactical/enemies/fault_finder"
};
*/
