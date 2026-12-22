::TLW.HooksMod.hook("scripts/skills/backgrounds/legend_shieldmaiden_background", function(q)
{
	q.create = @(__original) function()
	{
		__original();
		if (this.m.PerkTreeDynamic != null)
		{
			this.m.PerkTreeDynamic = clone this.m.PerkTreeDynamic;
			this.m.PerkTreeDynamic.Class = clone this.m.PerkTreeDynamic.Class;
		}
		this.m.PerkTreeDynamic.Class.extend([
			::Const.Perks.ClubClassTree,
		]);
	}
	
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push(
			{
				id = 13,
				type = "text",
				icon = "ui/icons/pov_melee_ranged_defense.png",
				text = "Melee and Ranged defense increased by [color=" + this.Const.UI.Color.NegativeValue + "]4[/color] when using a shield."
			}
		);
		ret.push({
			id = 14,
			type = "text",
			icon = "ui/icons/block.png",
			text = "[color=%positive%]+3[/color] Block."
		});
		return ret;
	}

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		_properties.Block += 3;
		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);

		if (actor != null && item != null && item.isItemType(this.Const.Items.ItemType.Shield))
		{
			_properties.MeleeDefense += 4;
			_properties.RangedDefense += 4;
		}
	}

})
