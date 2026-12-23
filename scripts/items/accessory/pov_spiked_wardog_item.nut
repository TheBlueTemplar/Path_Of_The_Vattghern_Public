this.pov_spiked_wardog_item <- this.inherit("scripts/items/accessory/legend_wardog_item", {

	m = {},

	function create()
	{
		this.legend_wardog_item.create();
		this.m.ID = "accessory.pov_spiked_wardog";
		this.m.Description += " Its overlapping iron plates and spiked helm protect its body and head.";
		this.m.ArmorScript = "scripts/items/armor/special/pov_spiked_dog_armor";
		this.m.Value = 850;
	}

	function setEntity( _entity )
	{
		this.legend_wardog_item.setEntity(_entity);
		if (_entity == null)
		{
			this.m.Icon = "tools/pov_spiked_wardog_70x70.png";
		}
	}
});
