::TLW.FactionTraits <- {
	MoralLow = 30,
	MoralHigh = 70,
	CollectorCivilStock = [40, 75, 100],
	CollectorMilitaryStock = [20, 50, 75],
	CollectorNamedChance = 10,
	MarauderWeaponValue = 1350,
	MarauderArmorValue = 1300,
	MarauderArmorDurability = 100,

	function currentTown()
	{
		return "State" in ::World && ::World.State != null ? ::World.State.getCurrentTown() : null;
	},

	function has(_faction, _trait)
	{
		return !::MSU.isNull(_faction) && _faction.hasTrait(_trait);
	},

	function townHas(_town, _trait)
	{
		return !::MSU.isNull(_town) && this.has(_town.getOwner(), _trait);
	},

	function recruitWeights(_owner)
	{
		local traits = ::Const.FactionTrait;
		local types = ::Const.BackgroundType;
		local weights = {};
		if (this.has(_owner, traits.Warmonger))
		{
			weights[types.Combat] <- 30;
			weights[types.OffendedByViolence] <- -30;
		}
		local outlaw = 0;
		if (this.has(_owner, traits.Sheriff))
		{
			weights[types.Crusader] <- 30;
			outlaw -= 30;
		}
		if (this.has(_owner, traits.Marauder)) outlaw += 30;
		if (outlaw != 0) weights[types.Outlaw] <- outlaw;
		if (this.has(_owner, traits.Collector)) weights[types.Educated] <- 30;
		if (this.has(_owner, traits.Tyrant)) weights[types.Noble] <- 30;
		if (this.has(_owner, traits.ManOfThePeople)) weights[types.Lowborn] <- 30;
		return weights;
	},

	function moralPriceRate(_owner, _reputation, _buying)
	{
		local direction = 0;
		if (_reputation <= this.MoralLow) direction = -1;
		else if (_reputation >= this.MoralHigh) direction = 1;
		local sheriff = this.has(_owner, ::Const.FactionTrait.Sheriff) ? 1 : 0;
		local marauder = this.has(_owner, ::Const.FactionTrait.Marauder) ? 1 : 0;
		direction *= sheriff - marauder;
		return 1.0 + (_buying ? -direction : direction) * 0.10;
	},

	function serviceRate(_town)
	{
		if (::MSU.isNull(_town)) return 1.0;
		local rate = this.townHas(_town, ::Const.FactionTrait.ManOfThePeople) ? 0.85 : 1.0;
		return rate * ::TLW.CrisisEconomy.getRates().Services;
	}
};

::Const.FactionTrait.Actions[::Const.FactionTrait.Settlement].extend([
	"scripts/factions/contracts/destroy_geists_location_action",
	"scripts/factions/contracts/destroy_forsaken_location_action",
	"scripts/factions/contracts/kill_rogue_vattghern_action",
	"scripts/factions/contracts/destroy_flesh_location_action"
]);

// Weights keep common crafting materials more frequent than parts from the tougher beasts.
::TLW.FactionTraits.BeastParts <- {
	["misc.adrenaline_gland"] = [3, "misc/adrenaline_gland_item"],
	["misc.acidic_saliva"] = [3, "misc/acidic_saliva_item"],
	["misc.ancient_wood"] = [2, "misc/ancient_wood_item"],
	["misc.frost_unhold_fur"] = [2, "misc/frost_unhold_fur_item"],
	["misc.ghoul_brain"] = [3, "misc/ghoul_brain_item"],
	["misc.ghoul_horn"] = [3, "misc/ghoul_horn_item"],
	["misc.ghoul_teeth"] = [3, "misc/ghoul_teeth_item"],
	["misc.glistening_scales"] = [3, "misc/glistening_scales_item"],
	["misc.glowing_resin"] = [1, "misc/glowing_resin_item"],
	["misc.heart_of_the_forest"] = [1, "misc/heart_of_the_forest_item"],
	["misc.hyena_fur"] = [3, "misc/hyena_fur_item"],
	["misc.legend_basilisk_eye"] = [2, "misc/legend_basilisk_eye_item"],
	["misc.legend_basilisk_feathers"] = [2, "misc/legend_basilisk_feathers_item"],
	["misc.legend_redback_poison_gland"] = [1, "misc/legend_redback_poison_gland_item"],
	["misc.lindwurm_blood"] = [1, "misc/lindwurm_blood_item"],
	["misc.lindwurm_bones"] = [1, "misc/lindwurm_bones_item"],
	["misc.lindwurm_scales"] = [1, "misc/lindwurm_scales_item"],
	["misc.mysterious_herbs"] = [3, "misc/mysterious_herbs_item"],
	["misc.parched_skin"] = [3, "misc/parched_skin_item"],
	["misc.petrified_scream"] = [3, "misc/petrified_scream_item"],
	["misc.poison_gland"] = [3, "misc/poison_gland_item"],
	["misc.poisoned_apple"] = [3, "misc/poisoned_apple_item"],
	["misc.serpent_skin"] = [3, "misc/serpent_skin_item"],
	["misc.spider_silk"] = [3, "misc/spider_silk_item"],
	["misc.sulfurous_rock"] = [2, "misc/sulfurous_rocks_item"],
	["misc.third_eye"] = [3, "misc/third_eye_item"],
	["misc.unhold_bones"] = [2, "misc/unhold_bones_item"],
	["misc.unhold_heart"] = [2, "misc/unhold_heart_item"],
	["misc.unhold_hide"] = [2, "misc/unhold_hide_item"],
	["misc.vampire_dust"] = [3, "misc/vampire_dust_item"],
	["misc.werewolf_pelt"] = [3, "misc/werewolf_pelt_item"],
	["misc.witch_hair"] = [3, "misc/witch_hair_item"],
	["misc.legend_basilisk_talon"] = [3, "loot/legend_basilisk_talon_item"],
	["supplies.strange_meat"] = [3, "supplies/strange_meat_item"],
	["misc.legend_rock_unhold_bones"] = [0, "misc/legend_rock_unhold_bones_item"],
	["misc.legend_rock_unhold_hide"] = [0, "misc/legend_rock_unhold_hide_item"],
	["misc.kraken_horn_plate"] = [0, "misc/kraken_horn_plate_item"],
	["misc.kraken_tentacle"] = [0, "misc/kraken_tentacle_item"],
	["misc.sabertooth"] = [2, "loot/sabertooth_item"],
	["misc.rainbow_scale"] = [2, "loot/rainbow_scale_item"],
	["misc.pov_ivory_spine_shard"] = [2, "loot/pov_ivory_spine_shard_item"]
};

::TLW.FactionTraits.MarauderWeapons <- [
	"weapons/shortsword", "weapons/arming_sword", "weapons/hand_axe",
	"weapons/flail", "weapons/longaxe", "weapons/morning_star", "weapons/scramasax",
	"weapons/boar_spear", "weapons/falchion", "weapons/barbarians/crude_axe",
	"weapons/short_bow", "weapons/hunting_bow", "weapons/light_crossbow",
	"weapons/legend_sturdy_sling", "weapons/legend_militia_glaive"
];

::TLW.FactionTraits.MarauderArmor <- [
	"armor/padded_leather", "armor/reinforced_leather_tunic", "armor/leather_lamellar",
	"armor/patched_mail_shirt", "armor/basic_mail_shirt", "armor/mail_shirt",
	"legend_armor/chain/legend_armor_mail_shirt", "legend_armor/chain/legend_armor_basic_mail",
	"legend_armor/chain/legend_armor_reinforced_mail_shirt",
	"legend_armor/chain/legend_armor_reinforced_worn_mail_shirt"
];

::TLW.FactionTraits.MarauderValuables <- [
	"loot/looted_valuables_item", "loot/signet_ring_item", "loot/silverware_item",
	"loot/silver_bowl_item", "loot/ancient_gold_coins_item", "loot/bone_figurines_item",
	"loot/bead_necklace_item", "loot/valuable_furs_item"
];
