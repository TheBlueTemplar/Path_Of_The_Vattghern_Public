this.pov_distilled_alcohol_03_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},

	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_distilled_alcohol_03";
		this.m.PreviewCraftable = this.new("scripts/items/misc/pov_distilled_alcohol_item");
		this.m.Cost = 110;
		local ingredients = [
			{ 
				Script = "scripts/items/supplies/mead_item", 
				Num = 1 
			},
			{ 
				Script = "scripts/items/supplies/preserved_mead_item", 
				Num = 1 
			}
		];
		this.init(ingredients);
	}

	function onCraft(_stash)
	{
		_stash.add(this.new("scripts/items/misc/pov_distilled_alcohol_item"));
	}
});
