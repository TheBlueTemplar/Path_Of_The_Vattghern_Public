::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_mastery_nets", function (q) {
	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		local item = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
		if (item != null && item.isItemType(::Const.Items.ItemType.Net) && (item.getAmmoMax() == 0 || item.getAmmo() > 0))
		{
			_properties.Block += 8;
			_properties.RangedDefense += 5;
		}
	}
});
