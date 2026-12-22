// Things I ALWAYS want applied are done after the hasFotn check, the others are done alone

// Perks Reworks/Tweaks (replacements, less compatible) - Not applied with Fotn on

// For some perks, I do both compatible and not compatible changes (additions and overwrites)
// In that case, these perks will be edited two times, here. See LegendFieldTriage for example

local function appendProfessionTooltip(_profession, _note)
{
	if (!(_profession in ::Const.Strings.ProfessionDescription))
	{
		return;
	}

	local description = ::Const.Strings.ProfessionDescription[_profession];
	local treeAttribution = description.find("[color=#0b0084]From the ");
	// Legends regenerates everything from the tree attribution onward.
	description = treeAttribution == null
		? ::strip(description) + _note
		: ::strip(description.slice(0, treeAttribution)) + _note + "\n" + description.slice(treeAttribution);

	local profession = ::Legends.Professions.ProfessionDefObjects[::Legends.Profession[_profession]];
	::Const.Strings.ProfessionDescription[_profession] = description;
	profession.Tooltip = description;

	local template = ::Legends.Professions.ProfessionsTreeTemplate.Map;
	if (profession.ID in template)
	{
		template[profession.ID].Tooltip = description;
	}
}

::Const.Strings.PerkDescription.FastAdaption = @"Adapt to your opponent's moves!

[color=%passive%][u]Passive:[/u][/color]
• Each missed attack adds a stack, granting [color=%positive%]+10%[/color] chance to hit per stack.

• Landing a hit with at least one stack refunds [color=%positive%]1 Action Point[/color], up to your maximum, and clears all stacks.";
if (::TLW.hasSSU)
{
	::Const.Strings.PerkDescription.FastAdaption += "\n\n• With Sellswords Updated, player-controlled characters gain two stacks per miss.";
}
::Const.Perks.PerkDefObjects[::Legends.Perk.FastAdaption].Tooltip = ::Const.Strings.PerkDescription.FastAdaption;

if (!::TLW.hasFOTN)
{
	// Replacements (Less compatible)
	::Const.Strings.PerkDescription.Duelist = ::MSU.String.replace(
		::Const.Strings.PerkDescription.Duelist,
		"When holding a Buckler in your offhand an extra [color=%positive%]+25%[/color] of damage ignores armor on Melee Attacks.",
		"With an eligible buckler or light shield in your offhand, gain [color=%positive%]+12.5%[/color] melee damage and damage to shields. An extra [color=%positive%]1/16 of Melee Skill[/color] in percentage points of damage ignores armor, up to [color=%positive%]10%[/color]."
	);
	::Const.Perks.PerkDefObjects[::Legends.Perk.Duelist].Tooltip = ::Const.Strings.PerkDescription.Duelist;

	::Const.Strings.PerkDescription.LegendPrayerOfFaith = "A prayer of devotion grants strength to your allies and baffles the undead.\n\n[color="+ ::Const.UI.Color.povPerkDarkOrange + "][u]Active:[/u][/color]\n• Unlocks the [color="+ ::Const.UI.Color.povPerkPurple + "]Prayer of Faith[/color] skill.\n\n• When activated adjacent allies gain [color=" + this.Const.UI.Color.PositiveValue + "]20%[/color] of your current Resolve as a bonus to Melee and Ranged Defense.\n\n• Adjacent cultists and undead are [color="+ ::Const.UI.Color.povPerkBurgundy + "]Baffled[/color].\n\n• [color="+ ::Const.UI.Color.povPerkBurgundy + "]Baffled[/color] enemies have their Melee Defense, Initiative, and Max Fatigue reduced by [color=" + this.Const.UI.Color.NegativeValue + "]15%[/color].\n\n•  Costs [color=" + this.Const.UI.Color.NegativeValue + "]5[/color] AP and [color=" + this.Const.UI.Color.NegativeValue + "]25[/color] Fatigue.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendPrayerOfFaith].Tooltip = ::Const.Strings.PerkDescription.LegendPrayerOfFaith;

	::Const.Strings.PerkDescription.LegendPrayerOfHope = "A prayer of hope and love restores wellbeing to your allies and tears at the undead.\n\n[color="+ ::Const.UI.Color.povPerkDarkOrange + "][u]Active:[/u][/color]\n• Unlocks the [color="+ ::Const.UI.Color.povPerkPurple + "]Prayer of Hope[/color] skill.\n\n• When activated adjacent allies gain [color=" + this.Const.UI.Color.PositiveValue + "]+20%[/color] of your current Resolve as Hitpoints spread out over several turns. Can not heal more than 10 Hitpoints per turn. \n\n• Inflicts a disintegrating ailment on each adjacent undead dealing damage equal to [color=" + this.Const.UI.Color.DamageValue + "]15%[/color] of your current resolve per turn, for two turns.\n\n• Does not work on cultists.\n\n• Costs [color=" + this.Const.UI.Color.NegativeValue + "]5[/color] AP and [color=" + this.Const.UI.Color.NegativeValue + "]30[/color] Fatigue.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendPrayerOfHope].Tooltip = ::Const.Strings.PerkDescription.LegendPrayerOfHope;

	::Const.Strings.PerkDescription.LegendPugilist = @"Hit 'em where it hurts!

[color=%passive%][u]Passive:[/u][/color]
• [color=%skill%]Punch![/color] deals [color=%positive%]40%[/color] more damage.

• [color=%skill%]Kick[/color] can be used with both hands occupied. It deals [color=%positive%]5-10[/color] base damage with [color=%positive%]80%[/color] effectiveness against armor.

• With at least [color=%positive%]50[/color] current body armor, Kick adds [color=%positive%]10%[/color] of that armor to its base damage, rounded down and capped at [color=%positive%]+50[/color].

• Hits with other attacks reduce Kick's AP cost, to a minimum of [color=%positive%]0 AP[/color].
";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendPugilist].Tooltip = ::Const.Strings.PerkDescription.LegendPugilist;

	::Const.Strings.PerkDescription.ShieldBash = @"Put your shield's weight behind the blow.

[color=%passive%][u]Passive:[/u][/color]
• Shield Bash and Buckler Bash add [color=%positive%]15%[/color] of the shield's maximum durability to base damage, rounded down and capped at [color=%positive%]+20[/color], then deal [color=%positive%]10%[/color] more damage.

• Both bashes have [color=%positive%]115%[/color] armor effectiveness and [color=%positive%]25%[/color] armor penetration before other bonuses.

• Shield Bash, Hook and Repel apply [color=%status%]Knocked Over[/color] on a hit against a netted, rooted or webbed target.
";
	::Const.Perks.PerkDefObjects[::Legends.Perk.ShieldBash].Tooltip = ::Const.Strings.PerkDescription.ShieldBash;

	::Const.Strings.PerkDescription.ShieldExpert = ::MSU.String.replace(
		::Const.Strings.PerkDescription.ShieldExpert,
		"[color=%skill%]Buckler Bash[/color] will now automatically attack after any other attack.",
		"[color=%skill%]Shield Bash[/color] and [color=%skill%]Buckler Bash[/color] deal [color=%positive%]10%[/color] more damage."
	);
	::Const.Perks.PerkDefObjects[::Legends.Perk.ShieldExpert].Tooltip = ::Const.Strings.PerkDescription.ShieldExpert;

	::Const.Strings.PerkDescription.LegendAmbidextrous += "\n• With a buckler equipped, eligible attacks follow up with a free [color=%skill%]Buckler Bash[/color] if the target is still adjacent.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendAmbidextrous].Tooltip = ::Const.Strings.PerkDescription.LegendAmbidextrous;

	::Const.Strings.PerkDescription.SpecCrossbow = "Master crossbows and firearms, and learn where to aim best.\n\n[color="+ ::Const.UI.Color.povPerkDarkOrange + "][u]Passive:[/u][/color]\n• Skills build up [color=" + this.Const.UI.Color.NegativeValue + "]25%[/color] less Fatigue.\n\n• An additional [color=" + this.Const.UI.Color.PositiveValue + "]10%[/color] of damage inflicted with crossbows ignores armor.\n\n• Handgonnes now require [color=" + this.Const.UI.Color.NegativeValue + "]6[/color] Action Points to reload and can be fired every turn instead of every other turn.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.SpecCrossbow].Tooltip = ::Const.Strings.PerkDescription.SpecCrossbow;

	// Replacements (Specialist Perks)
	::Const.Strings.PerkDescription.LegendSpecialistButcher = @"
	A butcher who knows where to cut through armor and leave a wound that keeps bleeding.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit, [color=%positive%]+10%[/color] armor penetration while using a Butcher's Cleaver or saw. Hits with eligible cleavers also apply a stacking graze that deals [color=%positive%]2[/color] damage per turn.

	• When taking [color=%perk%]Cleaver Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• For other weapons classified as Cleavers, but not Whips, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistButcher].Name = "Slaughterman";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistButcher].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistButcher;
	::Const.Strings.PerkDescription.LegendSpecialistBlacksmith = @"
	A master of hammer and anvil, breaking armor apart with the same skill used to forge it.

	[color=%passive%][u]Passive:[/u][/color]
	• While using a Blacksmith's Hammer gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]+20%[/color] effectiveness vs armor.

	• When taking [color=%perk%]Hammer Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• Grants [color=%positive%]+5%[/color] [color=%skill%]Repairing[/color] and [color=%skill%]Scavenging[/color] in camp.

	• For other weapons classified as One Handed Hammers, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistBlacksmith].Name = "Ironbreaker";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistBlacksmith].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistBlacksmith;
	::Const.Strings.PerkDescription.LegendSpecialistPrisoner = @"
	A lurking predator, finding the smallest openings to drive steel where armor offers no protection.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]+20%[/color] armor penetration while using any knife.

	• When taking [color=%perk%]Dagger Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• Gain [color=%positive%]+5[/color] Melee and Ranged defense while hidden.

	• For other weapons classified as Daggers, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistPrisoner].Name = "Cutthroat";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistPrisoner].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistPrisoner;
	::Const.Strings.PerkDescription.LegendSpecialistMilitia = @"
	A disciplined fighter trained to hold the line, striking swiftly at any who dare close the distance.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]15%[/color] melee damage on off-turn attacks, including Spearwall and attacks of opportunity, while using a Militia Spear, Wooden Spear or Ancient Spear.

	• When taking [color=%perk%]Spear Mastery[/color] you will also gain [color=%positive%]8%[/color] bonus damage.

	• Grants [color=%positive%]+10%[/color] [color=%skill%]Training[/color] while in camp.

	• For other weapons classified as Spears, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistMilitia].Name = "Phalanx";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistMilitia].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistMilitia;
	::Const.Strings.PerkDescription.LegendSpecialistBodyguard = @"
	One must have some guts to approach a big raging dude with an even bigger sword.

	[color=%passive%][u]Specialist Weapon Perk:[/u][/color]
	• Gain [color=%positive%]+12[/color] chance to hit, [color=%positive%]10%[/color] damage for all Melee area of effect attacks and [color=%positive%]20%[/color] damage when [color=%status%]Riposting[/color] when using a Longsword or Vatt'ghern Longsword.

	• When taking [color=%perk%]Sword Mastery[/color] gain [color=%positive%]10%[/color] damage.

	• For other weapons classified as a Two-Handed Sword, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";

	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistBodyguard].Name = "Reaver";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistBodyguard].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistBodyguard;
	::Const.Strings.PerkDescription.LegendSpecialistMiner = @"
	Trained to shatter stone and armor alike, striking with force that few defenses can withstand.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and deal at least [color=%positive%]10[/color] damage while using a Pickaxe or Military Pick. Attacks with these weapons bypass [color=%positive%]30%[/color] of the target's Block.

	• When taking [color=%perk%]Hammer Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• For other weapons classified as Two Handed Hammers, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.

	• The accuracy and mastery damage bonuses double against Ifrits and Rock Unholds.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistMiner].Name = "Stonebreaker";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistMiner].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistMiner;
	::Const.Strings.PerkDescription.LegendSpecialistFarmhand = @"
	A farmhand who uses the reach of familiar tools to strike enemies tied up by allies.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and deal [color=%positive%]20%[/color] more armor damage while using a Pitchfork, Wooden Pitchfork, Hoe or Scythe.

	• Deal [color=%positive%]10%[/color] more damage with these weapons against enemies engaged in melee by another ally.

	• When taking [color=%perk%]Polearm Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• Grants [color=%positive%]+1%[/color] movespeed at [color=%skill%]farmlands[/color] when in the world map.

	• For other weapons classified as Polearms, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistFarmhand].Name = "Haymaker";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistFarmhand].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistFarmhand;
	::Const.Strings.PerkDescription.LegendSpecialistPoacher = @"
	Living off forbidden kills, striking true and finishing beasts before they can flee.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]+10[/color] minimum damage while using a Wonky Bow, Short Bow or Goblin Bow.

	• When taking [color=%perk%]Bow Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• Increases [color=%skill%]Hunting[/color] progress by [color=%positive%]5%[/color] while assigned to the Supply Tent.

	• For other weapons classified as Bows, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.

	• The accuracy and mastery damage bonuses double against Wolves and Hyenas.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistPoacher].Name = "Game Hunter";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistPoacher].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistPoacher;
	::Const.Strings.PerkDescription.LegendSpecialistGravedigger = @"
	Used to burying the dead, now thrives among them, growing stronger as bodies pile up.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+12[/color] chance to hit while using a Shovel.

	• When taking [color=%perk%]Mace Mastery[/color] you will also gain [color=%positive%]12%[/color] bonus damage.

	• For other weapons classified as Two Handed Mace, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.

	• While wielding a two-handed mace, gain [color=%positive%]+1[/color] Initiative, damage and Resolve for every two corpses on the battlefield. These bonuses cap at [color=%positive%]+5[/color] with other maces and can go higher with a Shovel.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistGravedigger].Name = "Corpsewarden";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistGravedigger].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistGravedigger;
	::Const.Strings.PerkDescription.LegendSpecialistWoodsman = @"
	Timbeeeer!

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit while using a Woodcutter's Axe or Handsaw.

	• When taking [color=%perk%]Axe Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• For non-specialist weapons classified as Two Handed Axes, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.

	• Allows this character to harvest trees in battle.

	• The accuracy and mastery damage bonuses double against Schrats.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistWoodsman].Name = "Woodsman";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistWoodsman].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistWoodsman;
	::Const.Strings.PerkDescription.LegendSpecialistHerbalist = @"
	Used to gathering the yield of the land, now reaps the wounded with precise and merciless cuts.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]25%[/color] of lowered threshold to inflict injuries as additional damage to hitpoints while using a Sickle or a goblin notched blade.

	• When taking [color=%perk%]Sword Mastery[/color] you will also gain [color=%positive%]12%[/color] bonus damage. Additionally reduces the Action Point cost of [color=%skill%]Slash[/color] by [color=%negative%]1[/color] when using a Sickle.

	• Grants [color=%positive%]+5%[/color] [color=%skill%]Gathering[/color] while in camp.

	• For other weapons classified as One Handed Swords, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistHerbalist].Name = "Harvester";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistHerbalist].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistHerbalist;
	::Const.Strings.PerkDescription.LegendSpecialistShepherd = @"
	Fights at range with speed and awareness, pelting enemies and exploiting weaknesses in their defenses.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]20%[/color] additional armor damage when using a Sling, Slingshot or Sturdy Sling.

	• When taking [color=%perk%]Sling Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.

	• Grants [color=%positive%]+5%[/color] [color=%skill%]Scouting[/color] while in camp.

	• For other weapons classified as Slings, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistShepherd].Name = "Skirmisher";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistShepherd].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistShepherd;
	::Const.Strings.PerkDescription.LegendSpecialistCultist = @"
	A ruthless wielder of lash and chain, striking past defenses to deliver pain where it hurts most.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]+10[/color] percentage points to hit the head while using a Cat o' Nine Tails or Wooden Flail. Gain [color=%positive%]+10%[/color] armor effectiveness and [color=%positive%]+5%[/color] armor penetration.

	• When taking [color=%perk%]Flail Mastery[/color] or [color=%perk%]Cleaver Mastery[/color] you will also gain [color=%positive%]12%[/color] bonus damage.

	• For other weapons classified as Flails or Whips, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistCultist].Name = "Tormentor";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistCultist].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistCultist;
	::Const.Strings.PerkDescription.LegendSpecialistReaper = @"
	Once used to harvest the fields, now swings with practiced ease to cut down the living.

	[color=%passive%][u]Passive:[/u][/color]
	• Gain [color=%positive%]+15[/color] chance to hit while using a Scythe or Warscythe.

	• Also gain [color=%positive%]+20%[/color] effectiveness against armor and [color=%positive%]+10%[/color] armor penetration while using a Scythe or Warscythe.

	• Gain [color=%positive%]+5[/color] Threat while wielding a Scythe or Warscythe.

	• Area attacks with those weapons gain [color=%positive%]+10[/color] percentage points to hit and deal [color=%positive%]10%[/color] more damage.

	• When taking [color=%perk%]Polearm Mastery[/color] or [color=%perk%]Cleaver Mastery[/color] you will also gain [color=%positive%]15%[/color] bonus damage.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistReaper].Name = "Reaper";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistReaper].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistReaper;
	::Const.Strings.PerkDescription.LegendSpecialistInventor = @"
	A trained wielder of crude gunpowder weapons, striking with thunderous force and deadly precision.

	[color=%passive%][u]Specialist Weapon Perk:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit with a Handgonne. [color=%skill%]Reload[/color] costs [color=%negative%]1[/color] less Action Point.

	• With [color=%perk%]Crossbow Mastery[/color], deal [color=%positive%]14%[/color] more damage with a Handgonne.

	• Gain [color=%positive%]+10[/color] chance to hit while using a Firelance.

	• When taking [color=%perk%]Spear Mastery[/color] you will also gain [color=%positive%]14%[/color] bonus damage.

	• For other weapons classified as Firearms, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistInventor].Name = "Bombardier";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistInventor].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistInventor;
	::Const.Strings.PerkDescription.LegendSpecialistInquisition = @"
	A hardened hunter of the unnatural, striking down witches and spirits with steady aim and an unbreakable will.

	[color=%passive%][u]Specialist Weapon Perk:[/u][/color]
	• Gain [color=%positive%]+8[/color] ranged accuracy with a Hand Crossbow or Spiked Impaler, and [color=%positive%]+10[/color] melee accuracy with a Wooden Stake.

	• When taking [color=%perk%]Crossbow Mastery[/color] gain [color=%positive%]10%[/color] damage.

	• [color=%positive%]+5[/color] Resolve at morale checks against fear, panic or mind control effects.

	• For other weapons classified as Crossbows, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.

	• The accuracy and mastery damage bonuses double against Hexen and Alps.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistInquisition].Name = "Hexenjager";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistInquisition].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistInquisition;
	::Const.Strings.PerkDescription.LegendSpecialistClub = @"
	A rough fighter who batters opponents into exhaustion, breaking their strength with relentless blows.

	[color=%passive%][u]Specialist Weapon Perk:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit while using a Wooden Stick or Bludgeon.

	• Hits with any one-handed mace inflict [color=%positive%]+5[/color] Fatigue.

	• When taking [color=%perk%]Mace Mastery[/color] gain [color=%positive%]14%[/color] damage.

	• Other one-handed maces get reduced accuracy and mastery damage bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistClub].Name = "Enforcer";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistClub].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistClub;
	::Const.Strings.PerkDescription.LegendSpecialistRaider = @"
	Trained to aim for the head, delivering deadly blows that few can survive.

	[color=%passive%][u]Specialist Weapon Perk:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]+15%[/color] damage when hitting the head, while using a Hatchet, Crude Axe or Throwing Axe.

	• When taking [color=%perk%]Axe Mastery[/color] or [color=%perk%]Throwing Mastery[/color] gain [color=%positive%]10%[/color] damage.

	• For other weapons classified as One-Handed Axes, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistRaider].Name = "Skullsplitter";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistRaider].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistRaider;
	::Const.Strings.PerkDescription.LegendSpecialistSpearfisher = @"
	Throwing a spear and throwing a net is just muscle memory at this point.

	[color=%passive%][u]Specialist Weapon Perk:[/u][/color]
	• Gain [color=%positive%]+10[/color] chance to hit and [color=%positive%]+6[/color] minimum damage while using Javelins.

	• When taking [color=%perk%]Throwing Specialization[/color] gain [color=%positive%]10%[/color] damage.

	• Using a throwing weapon makes your next [color=%skill%]Throw Net[/color] cost [color=%positive%]0[/color] Action Points.

	• For other weapons classified as Throwing, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.
	";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistSpearfisher].Name = "Fowler";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistSpearfisher].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistSpearfisher;
	::Const.Strings.PerkDescription.LegendSpecialistSharpshooter = @"
	Hitting a mark at distance is second nature, with shots that rarely miss their target.

	[color=%passive%][u]Specialist Weapon Perk:[/u][/color]
	• Gain [color=%positive%]+12[/color] chance to hit while using a Warbow.

	• When taking [color=%perk%]Bow Mastery[/color] gain [color=%positive%]10%[/color] damage.

	• For other bows, get reduced weapon bonuses, from 14% of the full bonus at level 1 to 50% at level 10.

	• Gain [color=%positive%]+1[/color] range on supported bow attacks, subject to vision penalties.
	";

::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistSharpshooter].Name = "Sharpshooter";
::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistSharpshooter].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistSharpshooter;

	// Additions to Perks (very compatible)
	::Const.Strings.PerkDescription.SpecCrossbow +=@"
	• The [color="+ ::Const.UI.Color.povPerkPurple + "]\"Improvised Strike\"[/color] skill costs 50% less fatigue, and does [color="+ ::Const.UI.Color.PositiveValue + "]5 - 10[/color] more damage.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.SpecCrossbow].Tooltip = ::Const.Strings.PerkDescription.SpecCrossbow;

	::Const.Strings.PerkDescription.SpecThrowing +=@"
	• [color="+ ::Const.UI.Color.povPerkPurple + "]Melee Attacks[/color] with thrown weapons do  [color="+ ::Const.UI.Color.PositiveValue + "]15%[/color] more damage.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.SpecThrowing].Tooltip = ::Const.Strings.PerkDescription.SpecThrowing;

	::Const.Strings.PerkDescription.LegendRebound +=@"
	• Increases max fatigue by [color="+ ::Const.UI.Color.PositiveValue + "]5%[/color]";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendRebound].Tooltip = ::Const.Strings.PerkDescription.LegendRebound;

	::Const.Strings.PerkDescription.LegendSummonFalcon +=@"
	• Grants [color="+ ::Const.UI.Color.PositiveValue + "]+10%[/color] [color="+ ::Const.UI.Color.povPerkOrange + "]Scouting[/color] when assigned in the scouting tent.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSummonFalcon].Tooltip = ::Const.Strings.PerkDescription.LegendSummonFalcon;

	::Const.Strings.PerkDescription.BagsAndBelts +=@"
	• Also grants [color="+ ::Const.UI.Color.PositiveValue + "]+4[/color] [color="+ ::Const.UI.Color.povPerkOrange + "]Stash[/color] size. [color="+ ::Const.UI.Color.povTooltipGray + "](re-open inventory screen for this to take effect)[/color]";
	::Const.Perks.PerkDefObjects[::Legends.Perk.BagsAndBelts].Tooltip = ::Const.Strings.PerkDescription.BagsAndBelts;

	::Const.Strings.PerkDescription.Pathfinder +=@"
	[color="+ ::Const.UI.Color.povPerkDarkOrange + "][u]Additional Effect:[/u][/color]\n• Also grants [color="+ ::Const.UI.Color.PositiveValue + "]+0.75%[/color] [color="+ ::Const.UI.Color.povPerkOrange + "]Travel Speed[/color] on difficult terrain of the world map.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.Pathfinder].Tooltip = ::Const.Strings.PerkDescription.Pathfinder;

	::Const.Strings.PerkDescription.LegendMinnesanger +=@"• Gain [color="+ ::Const.UI.Color.PositiveValue + "]+10%[/color] Resolve.\n\n• Also, gain [color="+ ::Const.UI.Color.PositiveValue + "]+0.75%[/color] [color="+ ::Const.UI.Color.povPerkOrange + "]Barter[/color] multiplier";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendMinnesanger].Tooltip = ::Const.Strings.PerkDescription.LegendMinnesanger;

	::Const.Strings.PerkDescription.LegendSpecialistMusician +=@"
	• Also, gain [color="+ ::Const.UI.Color.PositiveValue + "]+5[/color] Ranged Defense when holding an instrument.\n\n• Gain [color="+ ::Const.UI.Color.PositiveValue + "]+0.75%[/color] [color="+ ::Const.UI.Color.povPerkOrange + "]Barter[/color] multiplier";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistMusician].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistMusician;

	::Const.Strings.PerkDescription.LegendThrustMaster +=@"
	• Also, gain [color="+ ::Const.UI.Color.PositiveValue + "]+5[/color] minimum damage, on ranged attacks with javelins and throwing spears";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendThrustMaster].Tooltip = ::Const.Strings.PerkDescription.LegendThrustMaster;

	::Const.Strings.PerkDescription.LegendHolyFlame +=@"
	• Also, the consecrated effect can [color="+ ::Const.UI.Color.PositiveValue + "]disrupt[/color] the unique abilities of some undead/spirit enemies.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendHolyFlame].Tooltip = ::Const.Strings.PerkDescription.LegendHolyFlame;

	::Const.Strings.PerkDescription.LegendRecuperation +=@"
	• Much less likely to get [color="+ ::Const.UI.Color.NegativeValue + "]drunk[/color], and also [color="+ ::Const.UI.Color.PositiveValue + "]immune[/color] to the effects of the following hangover.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendRecuperation].Tooltip = ::Const.Strings.PerkDescription.LegendRecuperation;

	::Const.Strings.PerkDescription.LegendSmashingShields +=@"
	• When using throwing axes, gain the [color="+ ::Const.UI.Color.povPerkPurple + "]Split Shield (Ranged)[/color] skill, an attack targeting the enemy\'s shields to break them. Always hits shielded enemies, and counts as a normal \"throw axe\" attack for others. Costs slightly more fatigue than a normal attack. Benefits from the damage bonus of this perk, but not axe mastery.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSmashingShields].Tooltip = ::Const.Strings.PerkDescription.LegendSmashingShields;

	::Const.Strings.PerkDescription.ShieldExpert +=@"
	• Additionally, damaging shield skills get [color="+ ::Const.UI.Color.PositiveValue + "]+20%[/color] damage.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.ShieldExpert].Tooltip = ::Const.Strings.PerkDescription.ShieldExpert;

	appendProfessionTooltip("LegendScholar", "]\n\n• Read [color="+ ::Const.UI.Color.PositiveValue + "]+92[/color] Books and Scrolls. Reading burnout is capped at 15 days.");

	::Const.Strings.PerkDescription.Student +=@"
	• Upon taking this perk, the character will begin [color="+ ::Const.UI.Color.PositiveValue + "]Learning to Read[/color] (if they don\'t know already). Once they can read, they gain +1 to their limit for Books and Scrolls. Reading burnout is capped at 30 days.";
	::Const.Perks.PerkDefObjects[::Legends.Perk.Student].Tooltip = ::Const.Strings.PerkDescription.Student;
}

// Aditions (Very Compatible)
::Const.Strings.PerkDescription.LegendAmbidextrous += "\n• Gain [color=%positive%]+5[/color] Block while both hands are empty.";
::Const.Perks.PerkDefObjects[::Legends.Perk.LegendAmbidextrous].Tooltip = ::Const.Strings.PerkDescription.LegendAmbidextrous;

::Const.Strings.PerkDescription.LegendMasteryNets += "\n• Gain [color=%positive%]+8[/color] Block and [color=%positive%]+5[/color] Ranged Defense while holding a usable net.";
::Const.Perks.PerkDefObjects[::Legends.Perk.LegendMasteryNets].Tooltip = ::Const.Strings.PerkDescription.LegendMasteryNets;

::Const.Strings.PerkDescription.LegendSpecialistSpearfisher += "\n• [color=%skill%]Throw Net[/color] builds up [color=%negative%]20%[/color] less Fatigue, stacking with Net Mastery.\n\n• Gain [color=%positive%]+15%[/color] Melee and Ranged Skill when attacking [color=%status%]Netted[/color] enemies.";
::Const.Perks.PerkDefObjects[::Legends.Perk.LegendSpecialistSpearfisher].Tooltip = ::Const.Strings.PerkDescription.LegendSpecialistSpearfisher;

appendProfessionTooltip("LegendAlchemy", "\n\n• [color="+ ::Const.UI.Color.povPerkBlue + "]Enables the examination of magically infused remains and corpses[/color] in the crafting menu");

local alchemyPathDescription = "\n\n• [color="+ ::Const.UI.Color.povPerkBlue + "]Starting this path eventually leads to unlocking Alchemy, allowing the dissection of some magically infused corpses[/color]\n";
foreach (profession in ["LegendCrafting", "LegendGathering", "LegendForaging", "LegendHerbcraft"])
{
	appendProfessionTooltip(profession, alchemyPathDescription);
}

appendProfessionTooltip("LegendFieldSurgery", "\n• [color="+ ::Const.UI.Color.povPerkBlue + "]Enables the dissection of non-supernatural corpses[/color] in the crafting menu");

local surgeryPathDescription = "\n\n• [color="+ ::Const.UI.Color.povPerkBlue + "]Monks, Surgeons, Anatomists, and certain other backgrounds versed in healing or magic can follow this path to Field Surgery, which allows the dissection of most humanoid and beast corpses.[/color]\n";
foreach (profession in ["LegendHealing", "LegendBandageBales"])
{
	appendProfessionTooltip(profession, surgeryPathDescription);
}

foreach (background in ["Monk", "LegendVala", "LegendDruid", "LegendCommanderRanger"])
{
	if (background in ::Legends.BackgroundProfessionTrees)
	{
		local special = ::Legends.BackgroundProfessionTrees[background].Profession.Special;
		if (special.find(::Legends.Profession.LegendFieldSurgery) == null)
		{
			special.push(::Legends.Profession.LegendFieldSurgery);
		}
	}
}

foreach (background in ["LegendVala", "LegendDruid"])
{
	if (background in ::Legends.BackgroundProfessionTrees)
	{
		local known = ::Legends.BackgroundProfessionTrees[background].Profession.Known;
		if (known.find(::Legends.Profession.LegendBandageBales) == null)
		{
			known.push(::Legends.Profession.LegendBandageBales);
		}
	}
}

::Const.Strings.PerkDescription.Adrenaline +=@"
• Cancels the [color="+ ::Const.UI.Color.povPainEffect + "]\"Severe Pain\"[/color] effect (from injuries) when used, and gives immunity to it while active";
::Const.Perks.PerkDefObjects[::Legends.Perk.Adrenaline].Tooltip = ::Const.Strings.PerkDescription.Adrenaline;

appendProfessionTooltip("LegendMetalworking", "\n• Can craft silver ingots from melted silver scrap (silver bowl and silverware)");

::Const.Strings.PerkDescription.InspiringPresence +=@"
• Reduces cooldown of the [color="+ ::Const.UI.Color.povPerkBlue + "]Raise the Banner!![/color] skill by 1 day";
::Const.Perks.PerkDefObjects[::Legends.Perk.InspiringPresence].Tooltip = ::Const.Strings.PerkDescription.InspiringPresence;
