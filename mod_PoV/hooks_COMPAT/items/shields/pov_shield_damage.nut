local function hookShieldDamage(_script, _min, _max)
{
	::TLW.HooksMod.hook(_script, function (q)
	{
		q.create = @(__original) function ()
		{
			__original();
			this.m.RegularDamage = _min;
			this.m.RegularDamageMax = _max;
		};
	});
}

hookShieldDamage("scripts/items/shields/buckler_shield", 5, 15);
hookShieldDamage("scripts/items/shields/pov_steel_buckler_shield", 10, 20);
hookShieldDamage("scripts/items/shields/beasts/schrat_shield", 15, 30);
hookShieldDamage("scripts/items/shields/beasts/legend_greenwood_schrat_shield", 15, 30);
hookShieldDamage("scripts/items/shields/special/legend_greenwood_schrat_shield", 15, 30);
hookShieldDamage("scripts/items/shields/legend_tower_shield", 10, 35);
hookShieldDamage("scripts/items/shields/legend_faction_tower_shield", 10, 35);
hookShieldDamage("scripts/items/shields/ancient/tower_shield", 10, 35);
hookShieldDamage("scripts/items/shields/ancient/legend_mummy_tower_shield", 10, 35);
hookShieldDamage("scripts/items/shields/greenskins/orc_heavy_shield", 20, 40);

local namedRanges = {
	["shield.pov_named_steel_buckler"] = [10, 20],
	["shield.pov_named_schrat"] = [15, 30],
	["shield.legend_craftable_schrat"] = [15, 30],
	["shield.legend_craftable_greenwood_schrat"] = [15, 30],
	["shield.legend_craftable_kraken"] = [25, 35],
	["shield.named_orc_heavy_shield"] = [20, 40]
};

local namedShieldBaseStats = {
	["shield.legend_craftable_schrat"] = { MeleeDefense = 20, RangedDefense = 20, StaminaModifier = -12, Condition = 50, ConditionMax = 50 },
	["shield.legend_craftable_greenwood_schrat"] = { MeleeDefense = 30, RangedDefense = 25, StaminaModifier = -12, Condition = 90, ConditionMax = 90 },
	["shield.legend_craftable_kraken"] = { MeleeDefense = 28, RangedDefense = 28, StaminaModifier = -18, Condition = 125, ConditionMax = 125 },
	["shield.named_lindwurm"] = { MeleeDefense = 20, RangedDefense = 30, StaminaModifier = -15, Condition = 70, ConditionMax = 70 }
};

::TLW.HooksMod.hook("scripts/items/shields/named/named_shield", function (q)
{
	q.randomizeValues = @(__original) function ()
	{
		local id = this.getID();
		// Legends captures these base values when it rolls the named shield.
		if (id in namedShieldBaseStats)
		{
			foreach (stat, value in namedShieldBaseStats[id]) this.m[stat] = value;
		}
		if (id in namedRanges)
		{
			this.m.RegularDamage = namedRanges[id][0];
			this.m.RegularDamageMax = namedRanges[id][1];
		}
		__original();
	};

	q.onSerialize = @(__original) function (_out)
	{
		if (this.getID() in namedRanges)
		{
			// Legends saves Block but does not serialize the rolled damage range.
			this.getFlags().set("PovShieldBashDamageMin", this.m.RegularDamage);
			this.getFlags().set("PovShieldBashDamageMax", this.m.RegularDamageMax);
		}
		__original(_out);
	};

	q.onDeserialize = @(__original) function (_in)
	{
		__original(_in);
		local id = this.getID();
		if (id in namedRanges)
		{
			local flags = this.getFlags();
			this.m.RegularDamage = flags.has("PovShieldBashDamageMin") ? flags.getAsInt("PovShieldBashDamageMin") : namedRanges[id][0];
			this.m.RegularDamageMax = flags.has("PovShieldBashDamageMax") ? flags.getAsInt("PovShieldBashDamageMax") : namedRanges[id][1];
		}
	};
});
