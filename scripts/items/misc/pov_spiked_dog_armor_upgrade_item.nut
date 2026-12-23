this.pov_spiked_dog_armor_upgrade_item <- this.inherit("scripts/items/misc/wardog_heavy_armor_upgrade_item", {

	m = {},

	function create()
	{
		this.wardog_heavy_armor_upgrade_item.create();
		this.m.ID = "misc.pov_spiked_dog_armor_upgrade";
		this.m.Name = "Spiked Dog Armor";
		this.m.Description = "A northern harness of overlapping iron plates and a spiked helm, fitted for a Wardog or Warhound. It protects the body and head at the cost of stamina and speed.";
		this.m.Icon = "armor_upgrades/pov_spiked_dog_armor.png";
		this.m.Value = 650;
	}

	function getTooltip()
	{
		local tooltip = this.wardog_heavy_armor_upgrade_item.getTooltip();
		foreach (entry in tooltip)
		{
			if (entry.id == 65)
			{
				entry.text = "Right-click or drag onto a Wardog or Warhound equipped by the currently selected character. This replaces any coat the dog already wears and consumes the upgrade.";
			}
		}
		return tooltip;
	}

	function onUse( _actor, _item = null )
	{
		local items = _actor.getItems();
		local dog = items.getItemAtSlot(::Const.ItemSlot.Accessory);
		if (dog == null || (_item != null && dog != _item))
		{
			return false;
		}

		local id = dog.getID();
		local breed;
		if (id == "accessory.legend_wardog" || id == "accessory.legend_armored_wardog" || id == "accessory.legend_heavily_armored_wardog"
			|| id == "accessory.wardog" || id == "accessory.armored_wardog" || id == "accessory.heavily_armored_wardog")
		{
			breed = "wardog";
		}
		else if (id == "accessory.legend_warhound" || id == "accessory.legend_armored_warhound" || id == "accessory.legend_heavily_armored_warhound"
			|| id == "accessory.warhound" || id == "accessory.armored_warhound" || id == "accessory.heavily_armored_warhound")
		{
			breed = "warhound";
		}
		else
		{
			return false;
		}

		local replacement = this.new("scripts/items/accessory/pov_spiked_" + breed + "_item");
		replacement.setName(dog.getName());
		replacement.setVariant(dog.getVariant());
		if (!items.unequip(dog))
		{
			return false;
		}
		if (!items.equip(replacement))
		{
			items.equip(dog);
			return false;
		}

		this.playInventorySound(null);
		return true;
	}
});
