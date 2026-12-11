::TLW.HooksMod.hook("scripts/skills/backgrounds/hedge_knight_background", function (q) {
	q.create = @(__original) function () {
		__original();
		if (this.m.PerkTreeDynamic != null)
		{
			this.m.PerkTreeDynamic = clone this.m.PerkTreeDynamic;
			this.m.PerkTreeDynamic.Class = clone this.m.PerkTreeDynamic.Class;
		}
		local r = this.Math.rand(1, 3);
		if (r == 1) {
			this.m.PerkTreeDynamic.Class.extend([
				::Const.Perks.RaiderClassTree,
			]);
		} else if (r == 2) {
			this.m.PerkTreeDynamic.Class.extend([
				::Const.Perks.ClubClassTree,
			]);
		} else if (r == 3) {
			this.m.PerkTreeDynamic.Class.extend([
				::Const.Perks.LongswordClassTree,
			]);
		}
	}

	q.getTooltip = @(__original) function () {
		local ret = __original();
		ret.push({
			id = 13,
			type = "text",
			icon = "ui/icons/bravery.png",
			text = "Reduces the Resolve of any opponent engaged in melee by [color=" + this.Const.UI.Color.NegativeValue + "]-5[/color]."
		});
		return ret;
	}

	q.onUpdate = @(__original) function (_properties) {
		__original(_properties);
		_properties.Threat += 5;
	}
})
