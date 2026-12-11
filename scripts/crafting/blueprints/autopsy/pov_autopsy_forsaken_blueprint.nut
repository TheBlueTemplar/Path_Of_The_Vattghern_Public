this.pov_autopsy_forsaken_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.pov_autopsy_forsaken";
		this.m.PreviewCraftable = this.new("scripts/items/autopsy/pov_autopsy_forsaken_item");
		this.m.Cost = 100;
		local ingredients = [
			{
				Script = "scripts/items/misc/corpse/pov_corpse_forsaken_item",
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
				local itemList = ::TLW.MutagensNormal;
				local itemRoll = itemList[this.Math.rand(0 , itemList.len() - 1)];
				item = this.new(itemRoll);
				_stash.add(item);
				if (this.World.Assets.isCamping()){this.World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Crafting).addCraftedItem(item);}
			}
	}

});

