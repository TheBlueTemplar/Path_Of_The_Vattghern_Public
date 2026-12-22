this.pov_monk_wraps <- this.inherit("scripts/items/accessory/gloves/legend_glove_item", {
	m = {
		RegularDamage = 4, // 9 total with the base punch.
		RegularDamageMax = 8, // 18 total with the base punch.
		ChokeMin = 12,
		ChokeMax = 18,
		ArmorDamageMult = 0.05, // 55% with the base punch.
		DirectDamageMult = 0.05, // 15% with the base punch.
		InventorySound = "sounds/combat/armor_leather_impact_01.wav"
	},

	function create()
	{
		this.legend_glove_item.create();
		this.m.ID = "accessory.pov_monk_wraps";
		this.m.Name = "Monk Wraps";
		this.m.Description = "Fine blue silk woven by monks of the eastern monasteries. Silver clouds adorn the backs of the hands, while a coarse weave along the palms gives the wearer a firmer grip on a struggling opponent.";
		this.m.Icon = "accessory/pov_monk_wraps.png";
		this.m.Value = 1000;
		this.m.StaminaModifier = 0;
	}

	function getTooltip()
	{
		local result = this.legend_glove_item.getTooltip();
		result.extend([
			{
				id = 16,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = "[color=%positive%]+3[/color] Initiative"
			},
			{
				id = 17,
				type = "text",
				icon = "ui/icons/bravery.png",
				text = "[color=%positive%]+3[/color] Resolve"
			}
		]);
		return result;
	}

	function onUpdateProperties(_properties)
	{
		this.legend_glove_item.onUpdateProperties(_properties);
		_properties.Initiative += 3;
		_properties.Bravery += 3;
	}
});
