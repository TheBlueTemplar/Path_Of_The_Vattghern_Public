this.pov_autopsy_sandgolem_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_sandgolem";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_sandgolem_item");
		this.m.Cost = 80;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_sandgolem_item",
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
				item = this.new("scripts/items/misc/anatomist/pov_sandgolem_mutagen_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 40)
			{
				item = this.new("scripts/items/loot/glittering_rock_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 20)
			{
				item = this.new("scripts/items/trade/uncut_gems_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 35)
		{
			item = this.new("scripts/items/misc/sulfurous_rocks_item");
			_stash.add(item);
			if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
		}
	}

});

