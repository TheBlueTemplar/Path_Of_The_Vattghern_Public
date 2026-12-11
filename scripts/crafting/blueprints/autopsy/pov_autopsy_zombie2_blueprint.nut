this.pov_autopsy_zombie2_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_zombie2";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_zombie2_item");
		this.m.Cost = 80;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_zombie2_item",
				Num = 1
			},
		];
		this.init(ingredients);
		this.initSkills([
			::Legends.Professions.new(::Legends.Profession.LegendFieldSurgery)
		]);
	}

	function onCraft( _stash )
	{
	    local item;
	    if (this.Math.rand(1, 100) <= 20)
			{
				item = this.new("scripts/items/pov_undead_alpha_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}

	}

});

