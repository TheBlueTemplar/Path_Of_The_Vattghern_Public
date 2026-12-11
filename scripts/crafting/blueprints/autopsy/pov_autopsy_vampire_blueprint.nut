this.pov_autopsy_vampire_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_vampire";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_vampire_item");
		this.m.Cost = 80;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_vampire_item",
				Num = 1
			},
		];
		this.init(ingredients);
		this.initSkills([
			::Legends.Professions.new(::Legends.Profession.LegendAlchemy)
		]);
	}

	function onCraft( _stash )
	{
	    local item;
	    if (this.Math.rand(1, 100) <= 10)
			{
				item = this.new("scripts/items/misc/anatomist/pov_vampire_mutagen_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 15)
			{
				item = this.new("scripts/items/misc/legend_ancient_scroll_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 35)
			{
				item = this.new("scripts/items/misc/vampire_dust_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
	}

});

