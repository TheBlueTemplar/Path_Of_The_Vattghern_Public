local named = ::Legends.Items.Named;

named.wrapTooltip = function ( _range )
{
	return ::TLW.NamedItemRolls.formatRange(_range);
};

local condition = named.HighlightNamedRoll.ConditionMax;
local isRightTooltip = condition.isRightTooltip;
condition.isRightTooltip = function ( _tooltip, _properties, _item = "weapon" )
{
	local matches = isRightTooltip.call(this, _tooltip, _properties, _item);
	if (matches)
		this.Text = ::MSU.String.replace(this.Text, "%positiveLighter%", ::Const.UI.Color.povNamedItemBarRoll);
	return matches;
};

local showArmorPotential = named.ShowArmorPotential;
named.ShowArmorPotential = function ( _item, _result )
{
	local conditionRows = [];
	foreach (row in _result)
	{
		if (row.rawin("id") && row.id == 4 && row.rawin("icon") && row.rawin("text")
			&& (row.icon == "ui/icons/armor_body.png" || row.icon == "ui/icons/armor_head.png"))
			conditionRows.push([row, row.text]);
	}

	showArmorPotential.call(this, _item, _result);
	foreach (entry in conditionRows)
	{
		local row = entry[0];
		local before = entry[1];
		local added = row.text.slice(before.len());
		if (added.len() > 3 && added.find(" [") == 0 && added.slice(-1) == "]")
			row.text = before + ::TLW.NamedItemRolls.formatRange(added.slice(2, -1), row.type == "progressbar");
	}
};
