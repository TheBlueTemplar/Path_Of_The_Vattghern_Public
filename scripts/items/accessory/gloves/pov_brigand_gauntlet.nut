this.pov_brigand_gauntlet <- this.inherit("scripts/items/accessory/gloves/legend_glove_item", {
	m = {
		RegularDamage = 7, // 12 total with the base punch.
		RegularDamageMax = 14, // 24 total with the base punch.
		ChokeMin = 4,
		ChokeMax = 8,
		ArmorDamageMult = 0.4,
		DirectDamageMult = 0.1,
		InventorySound = "sounds/combat/armor_leather_impact_01.wav"
	},

	function create()
	{
		this.legend_glove_item.create();
		this.m.ID = "accessory.pov_brigand_gauntlet";
		this.m.Name = "Brigand Gauntlet";
		this.m.Description = "Layers of hardened leather stitched together around chipped iron ridges. An outlaw's answer to a fair fistfight.";
		this.m.Icon = "accessory/pov_brigand_gauntlet.png";
		this.m.Value = 1750;
		this.m.StaminaModifier = -2;
	}

	function getTooltip()
	{
		local result = this.legend_glove_item.getTooltip();

		result.push({
			id = 16,
			type = "text",
			icon = "ui/icons/block.png",
			text = "[color=%positive%]+3[/color] Block"
		});
		result.push({
			id = 17,
			type = "text",
			icon = "ui/icons/damage_received.png",
			text = "Punches that deal Hitpoint damage apply stacking [color=%status%]Bleeding[/color] for [color=%damage%]2[/color] damage per turn."
		});
		return result;
	}

	function onUpdateProperties(_properties)
	{
		this.legend_glove_item.onUpdateProperties(_properties);
		_properties.Block += 3;
	}
});
