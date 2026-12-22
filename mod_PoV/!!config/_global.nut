// Global Economy Difficulty Modifications
// Ill try to comment in the default/legends values
// 0 = Beginner, 1 = Veteran, 2 = Expert, 3 = Legendary

::Const.Difficulty = {
	Easy = 0,
	Normal = 1,
	Hard = 2,
	Legendary = 3,
	BuyPriceMult = [ // Buying Prices Multiplier
		0.95, 	// 0.95
		1.05, 	// 1.00
		1.10, 	// 1.05
		1.15 	// 1.10
	],
	InjuryTreatmentPriceMult = [ // Huh??? XD
		0.85,
		1.00,
		1.15,
		1.40
	],
	TrainingPriceMult = [ // Training Hall sessions and trait rerolls
		0.85,
		1.00,
		1.15,
		1.40
	],
	TaxidermistPriceMult = [ // Self explanatory
		0.80,
		1.00,
		1.20,
		1.50
	],
	PortFareMult = [ // You must be DUMB not to get this
		0.80,
		1.00,
		1.25,
		1.60
	],
	TavernPriceMult = [ // Honestly wtf man learn to read ffs smh
		0.80,
		1.00,
		1.20,
		1.50
	],
	HireCostMult = [ // Upfront cost to hire recruits
		0.90,
		1.10, // usually Id rather have default values on normal diffs...
		1.20,
		1.45
	],
	WageMult = [ // Daily wages for company members
		0.90,
		1.10, // ...but in some cases I want to "slow things down"
		1.25,
		1.50
	],
	TryoutMult = [ // Cost to try out recruits
		0.90,
		1.15,
		1.30,
		1.55
	],
	RetinuePriceMult = [ // First-time (not last, roflmao) retinue hiring prices
		0.80,
		1.00,
		1.15,
		1.40
	],
	ItemAvailabilityMult = [ // Base item availability in shops, stacks with settlement situations
		1.05,
		1.00,
		0.95,
		0.90
	],
	LootCrownsMult = [ // Crowns looted from roaming parties and camps
		1.15,
		1.00,
		0.80,
		0.60
	],
	LootMedicineMult = [ // Medicine looted from roaming parties and camps
		1.10,
		1.00,
		0.90,
		0.80
	],
	LootAmmoMult = [ // Ammo looted from roaming parties and camps
		1.10,
		1.00,
		0.85,
		0.65
	],
	LootArmorPartsMult = [ // Tools looted from roaming parties and camps
		1.10,
		1.00,
		0.90,
		0.75
	],
	SellPriceMult = [ // Selling Prices Multiplier
		1.05, 	// 1.05
		0.95, 	// 1.00
		0.90, 	// 0.95
		0.85  	// 0.90
	],
	EnemyMult = [ // Scales Enemy Contract and Locations Enemy Difficulty
		0.90, 	// 0.85
		1.05, 	// 1.00
		1.10, 	// 1.15
		1.15  	// 1.00
	],
	PaymentMult = [ // Scales Payments you Receive
		1.1, 	// 1.1
		0.95, 	// 1.00
		0.90, 	// 0.95
		0.80 	// 0.90
	],
	MinPayments = [ // Minimum Received Payments
		50, 	// 100
		25, 	// 50
		15, 	// 30
		5 		// 10
	],
	MinHeadPayments = [ // Minimum Received Payments / Head
		12, 	// 15
		8, 		// 10
		4,		// 5
		1 		// 1 
	],
	CampCraftingMult = [ // Crafting and autopsy work per hour in camp
		1.10,
		1.00,
		0.90,
		0.80
	],
	CampEnchantingMult = [ // Enchanting work per hour in camp
		1.10,
		1.00,
		0.85,
		0.70
	],
	CampFletchingMult = [ // Ammo produced per hour in camp
		1.15,
		1.00,
		0.85,
		0.65
	],
	CampGatheringMult = [ // Supply Tent gathering and hunting work per hour
		1.10,
		1.00,
		0.90,
		0.75
	],
	CampSalvagingMult = [ // Salvage work per hour and tools recovered per item
		1.10,
		1.00,
		0.90,
		0.80
	],
	EscortCampWorkMult = 0.75, // Camp work speed while escorting a caravan
	HealMult = [ // Heal rate outside of camp
		0.80, 	// 1.00
		0.60, 	// 0.66
		0.25, 	// 0.33
		0.10   	// 0.10
	],
	RepairMult = [ // Repairs rate of camp building
		0.80, 	// 1.00
		0.60, 	// 0.66
		0.25, 	// 0.33
		0.10   	// 0.10
	],
	PassiveRepairMult = [ // Passive repair rate of equipped items
		1.1, 	// 1.00
		0.85, 	// 1.00
		0.70, 	// 1.00
		0.40  	// 1.00
	],
	PassiveStashRepairMult = [ // Passive repair rate of stashed items
		1.1,  	// 1.00
		0.75, 	// 0.66
		0.40, 	// 0.33
		0.15   	// 0.10
	],
	RetreatDefenseBonus = [ // Defense Bonus vs AOO granted when retreating
		25, 	// 30
		15, 	// 20
		5, 		// 10
		0  		// 0
	],
	XPMult = [ // Total XP Multiplier
		1.1,  	// 1.1
		0.95, 	// 1.0
		0.90, 	// 1.0
		0.85  	// 1.0
	],
	BattleXPByDeployedBrothers = [ // Kill XP by brothers deployed at battle start (1, 2, 3, 4, 5+)
		0.60,
		0.70,
		0.80,
		0.90,
		1.00
	],
	HumanBattleXPMult = [ // Kill XP from human enemies by combat difficulty
		0.75,
		0.70,
		0.70,
		0.65
	],
	BeastBattleXPMult = 1.20, // Kill XP from enemies in the Beasts faction
	MutantBattleXPMult = 1.20, // Applied once per mutated enemy
	MaxResources = [ 
	// Max Resource Amount (Seems to do nothing XD, see below)
	// Still changed them, but ignore that lmao, see below instead
		{
			Food = 200, 		// 300
			Ammo = 150, 		// 250
			Medicine = 75, 		// 100
			ArmorParts = 75 	// 100
		},
		{
			Food = 150, 		// 250
			Ammo = 100,			// 150
			Medicine = 60,		// 75
			ArmorParts = 60 	// 75
		},
		{
			Food = 100,			// 200
			Ammo = 75,			// 100
			Medicine = 50,		// 50
			ArmorParts = 50		// 75
		},
		{
			Food = 80,			// 100
			Ammo = 50,			// 75
			Medicine = 30,		// 30
			ArmorParts = 30		// 50
		}
	]
};

// Resources Max Values
// Goes from Beginner to Legendary
// Easier Diffs mostly nerfed, higher ones only light nerfs
::Const.LegendMod.MaxResources = [
	{
		Food = 250,			// 300 -50
		Ammo = 300,			// 500 -200
		Medicine = 150,		// 200 -50
		ArmorParts = 150,	// 200 -50
		Stash = 70 			// 80  -10
	},
	{
		Food = 175,			// 250 -75
		Ammo = 200,			// 250 -50
		Medicine = 75,		// 100 -25
		ArmorParts = 75,	// 100 -25
		Stash = 40			// 50  -10
	},
	{
		Food = 125,			// 200 -75
		Ammo = 80,			// 100 -20
		Medicine = 40,		// 50  -10
		ArmorParts = 40,	// 50  -10
		Stash = 25			// 25  ---
	},
	{
		Food = 40,			// 50  -10
		Ammo =  40,			// 50  -10
		Medicine = 20,		// 25  -5
		ArmorParts = 20,	// 25  -5
		Stash = 10			// 10  ---
	}
];

// Start Resources Edits
// Only light Nerfs here on easier diffs
::Const.LegendMod.StartResources = [
	{
		Money = 1700,		// 2000 -300
		Ammo = 75,			// 100  -25
		Medicine = 40,		// 50   -10
		ArmorParts = 40		// 50   -10
	},
	{
		Money = 900,		// 1000 -100
		Ammo = 40,			// 50   -10
		Medicine = 20,		// 25   -5
		ArmorParts = 20     // 25   -5
	},
	{
		Money = 500,		// 500 ---
		Ammo = 20, 			// 25  -5
		Medicine = 10, 		// 10  ---
		ArmorParts = 10 	// 10  ---
	},
	{
		Money = 0,			// unchanged
		Ammo = 0,			// unchanged
		Medicine = 0,		// unchanged
		ArmorParts = 0		// unchanged
	}
];


// Add new entities via a nice func. also check spawnlist_master.nut and relevant faction.nut

// Mercenary Faction
::Const.EntityType.PovMercenaryGunner <-
	::Const.EntityType.addNew("pov_bandit_gunner_orientation", "Mercenary Gunner", "Mercenary Gunners", this.Const.FactionType.NobleHouse);

::Const.EntityType.PovHiredBlade <-
	::Const.EntityType.addNew("pov_hired_blade_orientation", "Hired Blade", "Hired Blades", this.Const.FactionType.NobleHouse);

::Const.EntityType.PovHeadhunter <-
	::Const.EntityType.addNew("pov_headhunter_orientation", "Headhunter", "Headhunters", this.Const.FactionType.NobleHouse);	

::Const.EntityType.PovHiredGun <-
	::Const.EntityType.addNew("pov_hired_gun_orientation", "Hired Gun", "Hired Guns", this.Const.FactionType.NobleHouse);

::Const.EntityType.PovCompanyLeader <-
	::Const.EntityType.addNew("pov_company_leader_orientation", "Company Leader", "Company Leaders", this.Const.FactionType.NobleHouse);

::Const.EntityType.PovRogueVattghern <-
	::Const.EntityType.addNew("pov_vattghern_orientation", "Rogue Vatt\'ghern", "Rogue Vatt\'ghern", this.Const.FactionType.NobleHouse);			

// Noble/Military Faction
::Const.EntityType.PovNobleSeer <-
	::Const.EntityType.addNew("pov_noble_seer_orientation", "Noble Seer", "Noble Seers", this.Const.FactionType.NobleHouse);
::Const.EntityType.PovGunnerKnight <-
	::Const.EntityType.addNew("knight_orientation", "Flammenritter", "Flammenritter", this.Const.FactionType.NobleHouse);

// Bandit Faction
::Const.EntityType.PovBanditGunner <-
	::Const.EntityType.addNew("pov_bandit_gunner_orientation", "Brigand Gunner", "Brigand Gunners", this.Const.FactionType.Bandits);
::Const.EntityType.PovBrigandBrawler <-
	::Const.EntityType.addNew("pov_bandit_brawler_orientation", "Brigand Brawler", "Brigand Brawlers", this.Const.FactionType.Bandits);
::Const.EntityType.PovRogueSeer <-
	::Const.EntityType.addNew("pov_rogue_seer_orientation", "Rogue Seer", "Rogue Seers", this.Const.FactionType.Bandits);

// Mutant Faction
::Const.EntityType.PovForsaken <-
	::Const.EntityType.addNew("pov_forsaken_orientation", "Forsaken", "Forsaken", this.Const.FactionType.Bandits);

::Const.EntityType.PovForsaken_High <-
	::Const.EntityType.addNew("pov_forsaken_orientation", "Forsaken", "Forsaken", this.Const.FactionType.Bandits);

::Const.EntityType.PovForsaken_Boss <-
	::Const.EntityType.addNew("pov_forsaken_boss_orientation", "Forsaken", "Forsaken", this.Const.FactionType.Bandits);			

// Ghost Faction
::Const.EntityType.SwordGhost <-
	::Const.EntityType.addNew("pov_sword_ghost_orientation", "Swertgeist", "Swertgeister", this.Const.FactionType.Zombies);

::Const.EntityType.ArmorGhost <-
	::Const.EntityType.addNew("pov_armor_ghost_orientation", "Rüstunggheist", "Rüstunggheister", this.Const.FactionType.Zombies);

::Const.EntityType.PossessedBanditRaider <-
	::Const.EntityType.addNew("pov_possessed_bandit_raider_orientation", "Possessed Bandit Raider", "Possessed Bandit Raiders", this.Const.FactionType.Zombies);

::Const.EntityType.PossessedFootman <-
	::Const.EntityType.addNew("pov_possessed_footman_orientation", "Possessed Footman", "Possessed Footmen", this.Const.FactionType.Zombies);

::Const.EntityType.PossessedBillman <-
	::Const.EntityType.addNew("pov_possessed_billman_orientation", "Possessed Billman", "Possessed Billmen", this.Const.FactionType.Zombies);

::Const.EntityType.PossessedArbalester <-
	::Const.EntityType.addNew("pov_possessed_arbalester_orientation", "Possessed Arbalester", "Possessed Arbalesters", this.Const.FactionType.Zombies);

::Const.EntityType.PossessedGreatsword <-
	::Const.EntityType.addNew("pov_possessed_greatsword_orientation", "Possessed Greatsword", "Possessed Greatswords", this.Const.FactionType.Zombies);

::Const.EntityType.PossessedMercenary <-
	::Const.EntityType.addNew("pov_possessed_mercenary_orientation", "Possessed Mercenary", "Possessed Mercenaries", this.Const.FactionType.Zombies);

::Const.EntityType.PossessedWitchhunter <-
	::Const.EntityType.addNew("pov_possessed_witchhunter_orientation", "Possessed Witchhunter", "Possessed Witchhunters", this.Const.FactionType.Zombies);

// Nomad Faction
::Const.EntityType.PovPunchMonk <-
	::Const.EntityType.addNew("pov_punch_monk_orientation", "Silver Cloud Disciple", "Silver Cloud Disciples", this.Const.FactionType.OrientalBandits);
