local traits = ::Const.FactionTrait;
// Bruh AI is lazier than me lmfao xd
local function good(_text)
{
	return "[color=" + ::Const.UI.Color.PositiveValue + "]" + _text + "[/color]";
}
local function bad(_text)
{
	return "[color=" + ::Const.UI.Color.NegativeValue + "]" + _text + "[/color]";
}
local function append(_trait, _lines)
{
	local entry = ::Const.FactionNobleTraitConfig[_trait];
	entry.Description += "\n\n• " + _lines[0];
	for (local i = 1; i < _lines.len(); ++i) entry.Description += "\n• " + _lines[i];
}

append(traits.Warmonger, [
	good("+30%") + " Combat backgrounds for hire and " + bad("-30%") + " Offended by violence backgrounds for hire.",
	bad("-20%") + " medicine, food, and ammunition availability.",
	good("-10%") + " hiring and tryout costs."
]);

append(traits.Schemer, [
	"Positive relations with this house decay " + bad("30% faster") + ".",
	good("50% cheaper") + " paid tavern rumors, with a better chance of useful information.",
	"Occasionally spawns a mercenary company loyal only to this house. " + bad("Watch out!")
]);

append(traits.Sheriff, [
	"High moral reputation (70+) gives " + good("10% better") + " buying and selling prices.",
	"Low moral reputation (30 or lower) gives " + bad("10% worse") + " buying and selling prices.",
	good("+15%") + " contract payments.",
	bad("15% worse") + " buying and selling prices at black markets.",
	good("+30%") + " Religious backgrounds for hire and " + bad("-30%") + " Outlaw backgrounds for hire."
]);

append(traits.Collector, [
	good("+15%") + " sell price for valuables, monster parts, and goods crafted from monster parts.",
	good("+30%") + " Educated backgrounds for hire.",
	"Marketplaces can stock a monster part when they restock. The chance rises with settlement tier and is higher in civilian settlements.",
	"Chance for an extra " + good("named item") + " on marketplace restock.",
	"Named items cost " + bad("10% more") + " to buy and sell for " + good("10% more") + "."
]);

append(traits.Tyrant, [
	bad("-20%") + " available recruits.",
	good("+30%") + " Noble backgrounds for hire.",
	bad("-15%") + " item availability in shops."
]);

append(traits.ManOfThePeople, [
	good("+30%") + " Lowborn backgrounds for hire.",
	good("-15%") + " prices for settlement services.",
	good("+10%") + " food availability.",
	good("-10%") + " food buying prices and " + bad("-10%") + " food selling prices."
]);

append(traits.Marauder, [
	"Low moral reputation (30 or lower) gives " + good("10% better") + " buying and selling prices.",
	"High moral reputation (70+) gives " + bad("10% worse") + " buying and selling prices.",
	good("+30%") + " Outlaw backgrounds for hire.",
	"Marketplaces can stock extra damaged weapons and armor and occationally valuables taken as loot."
]);
