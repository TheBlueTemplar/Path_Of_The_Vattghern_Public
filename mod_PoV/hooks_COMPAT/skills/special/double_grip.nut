::TLW.getGripArmorPenetration <- function (_meleeSkill)
{
	return ::Math.maxf(0.0, ::Math.minf(20.0, _meleeSkill / 8.0)) / 100.0;
};

::TLW.formatGripArmorPenetration <- function (_bonus)
{
	local value = _bonus >= 0.20 ? "+20%" : format("+%.2f%%", _bonus * 100.0);
	return "[color=%positive%]" + value + "[/color]" + (_bonus >= 0.20 ? " (cap reached)" : "");
};

::TLW.HooksMod.hook("scripts/skills/special/double_grip", function (q)
{
	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		this.m.DirectDamageAdd = ::TLW.getGripArmorPenetration(_properties.MeleeSkill);
	};

	q.getTooltip = @(__original) function ()
	{
		local ret = __original();
		foreach (entry in ret)
		{
			if ("icon" in entry && entry.icon == "ui/icons/direct_damage.png")
			{
				entry.text = ::TLW.formatGripArmorPenetration(this.m.DirectDamageAdd) + " armor penetration (1/8 of Melee Skill, max 20%).";
				break;
			}
		}
		return ret;
	};

	q.getActorHoverTooltip = @(__original) function (_activeEntity, _stacks = 1)
	{
		return "[color=%positive%]+25%[/color] " + ::Legends.Text.inlineIcons("damage_dealt") + ", " + ::TLW.formatGripArmorPenetration(this.m.DirectDamageAdd) + " " + ::Legends.Text.inlineIcons("direct_damage");
	};
});
