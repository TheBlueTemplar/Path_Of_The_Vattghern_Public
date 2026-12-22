local durabilityRanges = {
	["shield.named_buckler"] = [30, 60],
	["shield.pov_named_steel_buckler"] = [60, 80]
};

::TLW.HooksMod.hook("scripts/items/shields/named/named_shield", function (q) {
	q.randomizeValues = @(__original) function ()
	{
		__original();
		local id = this.getID();
		if (id in durabilityRanges)
		{
			local range = durabilityRanges[id];
			local rng = "ItemSeedManager" in ::World && ::World.ItemSeedManager != null
				? ::World.ItemSeedManager.getRandomGenerator(this) : ::Math;
			this.m.ConditionMax = rng.rand(range[0], range[1]) * 1.0;
			this.m.Condition = this.m.ConditionMax;
		}
	}

	q.getTooltip = @(__original) function ()
	{
		local result = __original();
		local id = this.getID();
		if (!(id in durabilityRanges) || !::Legends.Mod.ModSettings.getSetting("ShowPotentialOnItems").getValue())
		{
			return result;
		}

		local range = durabilityRanges[id];
		local namedIcon = ::Legends.Items.Named.HighlightNamedRoll.ConditionMax.Icon;
		foreach (row in result)
		{
			if (row.id == 4 && row.type == "progressbar" && (row.icon == "ui/icons/asset_supplies.png" || row.icon == namedIcon))
			{
				row.icon = namedIcon;
				row.text = this.getCondition() + " / " + this.getConditionMax()
					+ ::TLW.NamedItemRolls.formatRange(range[0] + " to " + range[1], true);
				break;
			}
		}
		return result;
	}
});
