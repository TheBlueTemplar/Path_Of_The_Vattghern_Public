this.pov_flesh_powder_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_flesh_powder";
		this.m.PreviewCraftable = this.new("scripts/items/ammo/pov_rotten_flesh_bag");
		this.m.Cost = 160;
		local ingredients = [
			{
				Script = "scripts/items/ammo/powder_bag",
				Num = 1
			},
			{
				Script = "scripts/items/misc/pov_grafted_flesh_item",
				Num = 3
			},
			{
				Script = "scripts/items/loot/pov_rot_essence_special_item",
				Num = 1
			}
		];
		this.init(ingredients);
		this.initSkills([
			::Legends.Professions.new(::Legends.Profession.LegendAlchemy)
		]);
	}

	function onCraft( _stash )
	{
		_stash.add(this.new("scripts/items/ammo/pov_rotten_flesh_bag"));
	}

});

