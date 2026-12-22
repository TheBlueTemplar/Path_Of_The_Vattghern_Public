this.pov_spike_armored_wardog <- this.inherit("scripts/entity/tactical/armored_wardog", {
	m = {
		Name = "Spiked Wardog"
	},

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/armor/special/pov_spiked_dog_armor"));
	}
});
