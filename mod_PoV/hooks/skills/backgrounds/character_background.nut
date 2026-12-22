::TLW.HooksMod.hook("scripts/skills/backgrounds/character_background", function (q)
{
	q.m.PovLoadingPerkTree <- false;

	q.onDeserialize = @(__original) function (_in)
	{
		this.m.PovLoadingPerkTree = true;
		try
		{
			__original(_in);
		}
		catch (error)
		{
			this.m.PovLoadingPerkTree = false;
			throw error;
		}
		this.m.PovLoadingPerkTree = false;
	};

	q.rebuildPerkTree = @(__original) function (_tree)
	{
		local dynamic = this.m.PerkTreeDynamic;
		if (this.m.PovLoadingPerkTree && dynamic != null && ("Class" in dynamic))
		{
			// Legends merges these groups into the saved tree. Keep the saved specialist choices.
			local classes = [];
			foreach (group in dynamic.Class)
			{
				local filteredTree = [];
				local changed = false;
				local count = 0;
				foreach (row in group.Tree)
				{
					local perks = row.filter(function (_index, _perk)
					{
						local id = ::Const.Perks.PerkDefObjects[_perk].ID;
						return id.find("perk.legend_specialist_") != 0 || ::Const.Perks.isInTree(_tree, _perk);
					});
					count += perks.len();
					changed = changed || perks.len() != row.len();
					filteredTree.push(perks);
				}

				if (!changed)
				{
					classes.push(group);
				}
				else if (count > 0)
				{
					local filtered = clone group;
					filtered.Tree = filteredTree;
					classes.push(filtered);
				}
			}
			this.m.PerkTreeDynamic = clone dynamic;
			this.m.PerkTreeDynamic.Class = classes;
		}
		__original(_tree);
	};
});
