this.pov_spiked_warhound <- this.inherit("scripts/entity/tactical/armored_warhound", {
	m = {
		Name = "Spiked Warhound"
	},

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/armor/special/pov_spiked_dog_armor"));
	}
});
