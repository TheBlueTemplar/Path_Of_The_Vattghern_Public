this.pov_autopsy_basilisk_sentry_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_basilisk_sentry";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_basilisk_sentry_item");
		this.m.Cost = 90;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_basilisk_sentry_item",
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
    	if (this.Math.rand(1, 100) <= 15)
			{
				item = this.new("scripts/items/misc/anatomist/pov_basilisk_mutagen_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 60)
			{
				item = this.new("scripts/items/misc/legend_basilisk_eye_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 60)
			{
				item = this.new("scripts/items/misc/legend_basilisk_feathers_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 50)
			{
				item = this.new("scripts/items/loot/legend_basilisk_talon_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
	}

});

