::TLW.HooksMod.hook("scripts/entity/world/camp/buildings/crafting_building", function( q ) {

	q.m.PovAutopsyResults <- [];

	q.init = @(__original) function()
	{
		__original();
		this.m.PovAutopsyResults = [];
	}

	// Edit I make, to be called in blueprint items WITH a ifCamping check
	// Done for autopsy items, where the recipe can net multiple different items
	// With this edit, all these items will be shown as "crafted" in UI
	// Legends saves ItemsCrafted as blueprint IDs. Autopsy drops only belong in the report.
	q.addCraftedItem <- function( _item )
	{
		this.m.PovAutopsyResults.push({
			Before = this.m.ItemsCrafted.len(),
			icon = "ui/items/" + _item.getIcon(),
			text = "Crafting completed: " + ::Legends.Text.colorizeAndPluralize(_item.getName(), "positiveEvent") + "."
		});
	}

	q.getResults = @(__original) function()
	{
		local results = __original();
		if (this.m.PovAutopsyResults.len() == 0) return results;

		foreach (index, drop in this.m.PovAutopsyResults)
		{
			results.insert(drop.Before + index, { id = 0, icon = drop.icon, text = drop.text });
		}

		foreach (index, result in results)
		{
			result.id = 20 + index;
		}
		return results;
	}

	q.onDeserialize = @(__original) function(_in)
	{
		__original(_in);
		// Old saves can contain item IDs that Legends cannot resolve to blueprints.
		this.m.ItemsCrafted = this.m.ItemsCrafted.filter(@(_index, _blueprint) _blueprint != null);
		this.m.PovAutopsyResults = [];
	}

});
