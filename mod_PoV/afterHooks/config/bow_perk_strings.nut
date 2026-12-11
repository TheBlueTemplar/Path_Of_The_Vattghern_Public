::Const.Strings.PerkDescription.Bullseye = ::MSU.String.replace(
	::Const.Strings.PerkDescription.Bullseye,
	"[color=%skill%]Aimed Shot[/color] and [color=%skill%]Full Draw[/color]",
	"[color=%skill%]Aimed Shot[/color]"
);
::Const.Perks.PerkDefObjects[::Legends.Perk.Bullseye].Tooltip = ::Const.Strings.PerkDescription.Bullseye;

local bowMastery = ::Const.Strings.PerkDescription.SpecBow;
local fullDraw = bowMastery.find("[color=%skill%]Full Draw[/color]");
if (fullDraw != null)
{
	local lineStart = fullDraw;
	while (lineStart > 0 && bowMastery[lineStart - 1] != '\n') --lineStart;
	local lineEnd = bowMastery.find("\n", fullDraw);
	bowMastery = bowMastery.slice(0, lineStart) + (lineEnd == null ? "" : bowMastery.slice(lineEnd + 1));
	::Const.Strings.PerkDescription.SpecBow = bowMastery;
	::Const.Perks.PerkDefObjects[::Legends.Perk.SpecBow].Tooltip = bowMastery;
}
