::TLW.addBlockBypassTooltip <- function (_tooltip, _bypass)
{
	if (_bypass <= 0.0) return _tooltip;

	// Replace the generic Legends row when it is present.
	_tooltip = _tooltip.filter(@(_, row) !("text" in row)
		|| row.text.find("Reduce the damage mitigated from block by") != 0);
	_tooltip.push({
		id = 8,
		type = "text",
		icon = "ui/icons/block.png",
		text = "Ignores [color=%positive%]" + ::Math.round(_bypass * 100) + "%[/color] of the target's Block."
	});
	return _tooltip;
};

// Currently unused, check it out
/*
local colors = [
	["rune",  ::Const.UI.Color.RuneColor],
	["passive",  ::Const.UI.Color.Passive],
	["active",  ::Const.UI.Color.Active],
	["oneTimeEffect",  ::Const.UI.Color.OneTimeEffect],
	["status",  ::Const.UI.Color.Status],
	["skill",  ::Const.UI.Color.Skill],
	["perk",  ::Const.UI.Color.Perk],
	["positive", ::Const.UI.Color.PositiveValue],
	["negative", ::Const.UI.Color.NegativeValue],
	["positiveEvent", ::Const.UI.Color.PositiveEventValue],
	["negativeEvent", ::Const.UI.Color.NegativeEventValue],
	["damage", ::Const.UI.Color.DamageValue],
];

::TLW.tooltip <- function (_text, _vars = [])  {
	_vars.extend(colors);
	return ::buildTextFromTemplate(::strip(_text), _vars);
}
*/
