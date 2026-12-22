this.pov_heavy_armored_wardog <- this.inherit("scripts/entity/tactical/armored_wardog", {
	m = {
		Name = "Heavy Armored Wardog"
	},

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/armor/special/wardog_heavy_armor"));
	}
});
