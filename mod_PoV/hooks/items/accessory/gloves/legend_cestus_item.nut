::TLW.HooksMod.hook("scripts/items/accessory/gloves/legend_cestus_item", function (q) {
	q.onUpdateProperties = @(__original) function (_properties)
	{
		__original(_properties);
		_properties.Block += 2;
	}

	q.getTooltip = @(__original) function ()
	{
		local result = __original();
		result.push({
			id = 16,
			type = "text",
			icon = "ui/icons/block.png",
			text = "[color=%positive%]+2[/color] Block"
		});
		return result;
	}
});
