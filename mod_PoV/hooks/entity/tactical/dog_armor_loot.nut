local armorUpgrades = {
	["armor.body.wardog_armor"] = "scripts/items/misc/wardog_armor_upgrade_item",
	["armor.body.wardog_heavy_armor"] = "scripts/items/misc/wardog_heavy_armor_upgrade_item",
	["armor.body.legend_sighthound_armor"] = "scripts/items/misc/wardog_armor_upgrade_item",
	["armor.body.pov_spiked_dog_armor"] = "scripts/items/misc/pov_spiked_dog_armor_upgrade_item"
};

foreach (breed in ["wardog", "warhound"])
{
	::TLW.HooksMod.hook("scripts/entity/tactical/" + breed, function (q) {
		q.onDeath = @(__original) function ( _killer, _skill, _tile, _fatalityType )
		{
			local loot = null;
			if (_tile != null && _fatalityType != ::Const.FatalityType.Unconscious && !this.isAlliedWithPlayer())
			{
				local items = this.getItems();
				local armor = items.getItemAtSlot(::Const.ItemSlot.Body);
				if (armor != null && armor.getID() in armorUpgrades && items.canDropItems(_killer))
				{
					local id = armor.getID();
					local chance = id == "armor.body.pov_spiked_dog_armor" && this.getType() == ::Const.EntityType.Warhound ? 3 : 2;
					if (::Math.rand(1, 100) <= chance)
					{
						loot = armorUpgrades[id];
					}
				}
			}

			__original(_killer, _skill, _tile, _fatalityType);
			if (loot != null)
			{
				this.new(loot).drop(_tile);
			}
		}
	});
}
