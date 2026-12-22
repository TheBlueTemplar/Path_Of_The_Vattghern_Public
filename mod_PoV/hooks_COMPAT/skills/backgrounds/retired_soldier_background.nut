::TLW.HooksMod.hook("scripts/skills/backgrounds/retired_soldier_background", function(q)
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
			::Const.Perks.MilitiaClassTree,
		]);
	}
	
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push(
			{
				id = 11,
				type = "text",
				icon = "ui/icons/armor_body.png",
				text = "Reduced Armor Damage Taken by [color=" + this.Const.UI.Color.PositiveValue + "]8%[/color]."
			}
		);
		ret.push({
			id = 14,
			type = "text",
			icon = "ui/icons/block.png",
			text = "[color=%positive%]+1[/color] Block."
		});
		return ret;
	}

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		_properties.Block += 1;
	}

	q.onBeforeDamageReceived = @(__original) function( _attacker, _skill, _hitInfo, _properties )
	{
		__original(_attacker, _skill, _hitInfo, _properties);
		_properties.DamageReceivedArmorMult *= 0.92;
	}
})
