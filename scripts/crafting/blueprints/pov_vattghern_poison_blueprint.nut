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
			this.new("scripts/skills/effects/pov_spider_mutagen_upgraded_effect")
		]);
	}

	function getDescription()
	{
		return this.blueprint.getDescription() + "\n\nRequires a Vatt'ghern in the company with the Spider Mutation or its Redback Spider upgrade.";
	}

	function requirementsMet( _ids )
	{
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			local skills = bro.getSkills();
			if (skills.hasSkill("trait.pov_witcher"))
			{
				foreach (id in _ids)
				{
					if (skills.hasSkill(id))
					{
						return true;
					}
				}
			}
		}
		return false;
	}

	function craft()
	{
		// Legends can keep a previously crafted recipe visible after its requirements are lost.
		if (this.isCraftable())
		{
			this.blueprint.craft();
		}
	}

	function onCraft(_stash) {
		_stash.add(this.new("scripts/items/accessory/pov_vattghern_poison_item"));
	}

});
