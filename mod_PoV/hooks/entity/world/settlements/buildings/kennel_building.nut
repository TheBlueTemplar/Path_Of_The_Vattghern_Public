::TLW.HooksMod.hook("scripts/entity/world/settlements/buildings/kennel_building", function (q) {
	q.getDefaultShopList = @(__original) function ()
	{
		local list = __original();
		if (this.m.Settlement.getTile().SquareCoords.Y > ::World.getMapSize().Y * 0.7)
		{
			list.push({ R = 92, P = 1.0, S = "misc/pov_spiked_dog_armor_upgrade_item" });
			list.push({ R = 96, P = 1.0, S = "accessory/pov_spiked_warhound_item" });
		}
		return list;
	}
});
