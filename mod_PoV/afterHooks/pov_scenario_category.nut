local origins = [
	"scenario.pov_testing",
	"scenario.pov_new_company",
	"scenario.pov_last_witchers",
	"scenario.pov_solo_last_witchers",
	"scenario.pov_mutants",
	"scenario.pov_donkeys"
];

// Legends 20.0.8 swaps the index and ID in addGroup's array loop.
local groups = ::Legends.Scenarios.Groups;
local groupIndex = groups.find("PoV");
if (groupIndex == null)
{
	groupIndex = groups.len();
	groups.push("PoV");
}

foreach (index, id in origins)
{
	::Legends.Scenarios.Order[id] <- (5 + groupIndex) * 100 + index;
}
