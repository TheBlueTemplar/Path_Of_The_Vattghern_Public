this.pov_vattghern_poison_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},

	function create() {
		this.blueprint.create();
		this.m.ID = "blueprint.pov_vattghern_poison";
		this.m.PreviewCraftable = this.new("scripts/items/accessory/pov_vattghern_poison_item");
		this.m.Cost = 80;
		local ingredients = [
			{
				Script = "scripts/items/misc/poison_gland_item",
				Num = 3
			}
		];
		this.init(ingredients);
		this.initSkillsOneOf([
			this.new("scripts/skills/effects/pov_spider_mutagen_effect"),
			this.new("scripts/skills/effects/pov_spider_mutagen_upgraded_effect"),
			::Legends.Professions.new(::Legends.Profession.LegendAlchemy)
		]);
	}

	function onCraft(_stash) {
		_stash.add(this.new("scripts/items/accessory/pov_vattghern_poison_item"));
	}

});
