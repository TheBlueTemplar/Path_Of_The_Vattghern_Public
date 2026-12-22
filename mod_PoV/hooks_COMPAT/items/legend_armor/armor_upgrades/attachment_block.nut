local attachmentBlock = {
	legend_pauldron_strong_upgrade = 1,
	legend_pauldron_upgrade = 2,
	legend_pauldron_heavy_upgrade = 3,
	legend_bone_platings_upgrade = 4,
	legend_light_gladiator_upgrade = 1,
	legend_heavy_gladiator_upgrade = 2
};

foreach (script, block in attachmentBlock)
{
	local bonus = block;
	::TLW.HooksMod.hook("scripts/items/legend_armor/armor_upgrades/" + script, function (q) {
		q.onUpdateProperties = @(__original) function (_properties)
		{
			__original(_properties);
			// The displayed condition rounds down even while the layer still has durability.
			if (this.m.Condition > 0)
			{
				_properties.Block += bonus;
			}
		}

		q.applyEffectTooltips = @(__original) function (_tooltip)
		{
			__original(_tooltip);
			_tooltip.push({
				id = 45,
				type = "text",
				icon = "ui/icons/block.png",
				text = "[color=%positive%]+" + bonus + "[/color] Block while this layer has durability."
			});
		}
	});
}
