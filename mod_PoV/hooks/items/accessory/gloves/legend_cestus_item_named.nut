::TLW.HooksMod.hook("scripts/items/accessory/gloves/legend_cestus_item_named", function (q) {
	q.onUpdateProperties = @(__original) function (_properties)
	{
		__original(_properties);
		_properties.Block += 4;
	}

	q.getTooltip = @(__original) function ()
	{
		local result = __original();
		result.push({
			id = 16,
			type = "text",
			icon = "ui/icons/block.png",
			text = "[color=%positive%]+4[/color] Block"
		});
		return result;
	}
});
