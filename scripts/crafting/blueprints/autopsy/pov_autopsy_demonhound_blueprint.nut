this.pov_autopsy_demonhound_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_demonhound";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_demonhound_item");
		this.m.Cost = 90;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_demonhound_item",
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
    	if (this.Math.rand(1, 100) <= 20)
			{
				item = this.new("scripts/items/misc/anatomist/pov_ghost_mutagen_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 30)
			{
				item = this.new("scripts/items/misc/legend_demon_hound_bones_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
	}

});

