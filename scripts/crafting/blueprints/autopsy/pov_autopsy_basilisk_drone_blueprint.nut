this.pov_autopsy_basilisk_drone_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_basilisk_drone";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_basilisk_drone_item");
		this.m.Cost = 80;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_basilisk_drone_item",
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
    	if (this.Math.rand(1, 100) <= 10)
			{
				item = this.new("scripts/items/misc/anatomist/pov_basilisk_mutagen_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 40)
			{
				item = this.new("scripts/items/misc/legend_basilisk_eye_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 40)
			{
				item = this.new("scripts/items/misc/legend_basilisk_feathers_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 30)
			{
				item = this.new("scripts/items/loot/legend_basilisk_talon_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
	}

});

