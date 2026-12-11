this.pov_autopsy_lindwurm2_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_lindwurm2";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_lindwurm2_item");
		this.m.Cost = 90;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_lindwurm2_item",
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
				item = this.new("scripts/items/misc/anatomist/pov_lindwurm_mutagen_upgrade_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 40)
			{
				item = this.new("scripts/items/misc/anatomist/pov_lindwurm_mutagen_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 75)
			{
				item = this.new("scripts/items/misc/lindwurm_blood_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 75)
			{
				item = this.new("scripts/items/misc/lindwurm_scales_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
		if (this.Math.rand(1, 100) <= 75)
			{
				item = this.new("scripts/items/misc/lindwurm_bones_item");
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
	}

});

