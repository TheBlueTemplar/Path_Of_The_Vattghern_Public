::TLW.HooksMod.hook("scripts/ui/screens/world/modules/camp_screen/camp_crafting_dialog_module", function (q) {

	q.m.PovRecipeSearch <- "";

	q.onShow = @(__original) function ()
	{
		this.m.PovRecipeSearch = "";
		local result = __original();
		result.PovRecipeSearch <- this.m.PovRecipeSearch;
		return result;
	}

	q.onPovRecipeSearch <- function (_data)
	{
		if (_data == null || typeof _data != "table" || !("Query" in _data) || typeof _data.Query != "string")
		{
			return;
		}

		this.m.PovRecipeSearch = ::strip(_data.Query).tolower();
		this.m.CurrentPage = 0;
		this.loadBlueprints();
	}

	q.loadBlueprints = @() function ()
	{
		local recipes = ::World.Crafting.getQualifiedBlueprintsForUI(this.m.InventoryFilter, this.m.Title);
		local query = this.m.PovRecipeSearch;
		if (query.len() != 0)
		{
			recipes = recipes.filter(@(_, recipe) recipe.Name.tolower().find(query) != null);
		}

		local pages = ::Math.floor((recipes.len() + 3) / 4);
		this.m.CurrentPage = ::Math.max(0, ::Math.min(this.m.CurrentPage, pages - 1));
		local start = this.m.CurrentPage * 4;
		this.m.JSHandle.asyncCall("loadFromData", {
			Blueprints = recipes.slice(start, ::Math.min(start + 4, recipes.len())),
			CurrentPage = this.m.CurrentPage,
			Pages = pages,
			PovRecipeSearch = query
		});
	}
});
