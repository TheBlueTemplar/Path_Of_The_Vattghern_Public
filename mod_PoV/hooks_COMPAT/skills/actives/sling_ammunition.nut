local function hookSlingShot(_path)
{
	::TLW.HooksMod.hook(_path, function (q)
	{
		q.m.PoVSlingShotAmmo <- null;
		q.m.PoVResolvingSlingShot <- false;

		q.getPoVSlingAmmo <- function ()
		{
			local ammo = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Ammo);
			return ammo != null && ammo.getAmmoType() == ::Const.Items.AmmoType.SlingStones ? ammo : null;
		};

		q.getTooltip = @(__original) function ()
		{
			local tooltip = __original();
			local ammo = this.getPoVSlingAmmo();
			if (ammo == null) return tooltip;

			local count = ammo.getAmmo();
			tooltip.push({
				id = 8,
				type = "text",
				icon = count > 0 ? "ui/icons/ammo.png" : "ui/tooltips/warning.png",
				text = count > 0
					? "Has [color=" + ::Const.UI.Color.PositiveValue + "]" + count + "[/color] special sling stones left"
					: "[color=" + ::Const.UI.Color.NegativeValue + "]Out of special sling stones.[/color] Uses regular stones instead."
			});
			return tooltip;
		};

		q.onAfterUpdate = @(__original) function (_properties)
		{
			__original(_properties);
			local ammo = this.getPoVSlingAmmo();
			if (ammo != null && "PoVSlingRangeBonus" in ammo.m && ::TLW.appliesPoVSlingAmmo(this, ammo))
			{
				this.m.MaxRange += ammo.m.PoVSlingRangeBonus;
			}
		};

		q.onUse = @(__original) function (_user, _targetTile)
		{
			local ammo = this.getPoVSlingAmmo();
			this.m.PoVSlingShotAmmo = ammo != null && ammo.getAmmo() > 0 ? ammo.weakref() : null;
			this.m.PoVResolvingSlingShot = true;
			if (this.m.PoVSlingShotAmmo != null) ammo.consumeAmmo();

			local result = __original(_user, _targetTile);
			this.m.PoVResolvingSlingShot = false;
			return result;
		};

		q.onPerformAttack = @(__original) function (_tag)
		{
			// The scheduled attack calculates damage after the stone has been spent.
			_tag.Skill.m.PoVResolvingSlingShot = true;
			local result = __original(_tag);
			_tag.Skill.m.PoVResolvingSlingShot = false;
			return result;
		};
	});
}

hookSlingShot("scripts/skills/actives/sling_stone_skill");
hookSlingShot("scripts/skills/actives/legend_sling_heavy_stone_skill");
