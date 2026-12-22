::TLW.HooksMod.hook("scripts/skills/backgrounds/legend_ironmonger_background", function(q)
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
			::Const.Perks.HammerClassTree,
		]);
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push(
			{
				id = 13,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = "Fatigue cost of using hammers reduced by [color=" + this.Const.UI.Color.PositiveValue + "]10%[/color]."
			}
		);
		return ret;
	}
});

::TLW.HooksMod.hook("scripts/skills/skill", function(q)
{
	q.getFatigueCost = @(__original) function ()
	{
		local cost = __original();
		local item = this.getItem();
		local container = this.getContainer();
		if (this.isAttack() && !this.isRanged() && item != null && !item.isNull()
			&& item.isItemType(::Const.Items.ItemType.Weapon)
			&& item.isWeaponType(::Const.Items.WeaponType.Hammer)
			&& container != null && container.hasSkill(::Legends.Backgrounds.getID(::Legends.Background.LegendIronmonger)))
		{
			return this.Math.round(cost * 0.90);
		}

		return cost;
	};
});
