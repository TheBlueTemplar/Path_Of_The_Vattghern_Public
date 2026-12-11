this.pov_mutagen_research_follower <- this.inherit("scripts/retinue/follower", {
	m = {},
	function create()
	{
		this.follower.create();
		this.m.ID = ::TLW.MutagenResearchID;
		this.m.Name = "Mutagen Research Tools";
		this.m.Description = "\"Know your Enemy\" - By researching these peculiar mutations, we could benefit in many different ways.";
		this.m.Image = "ui/campfire/pov_mutagen_research";
		this.m.Cost = 7500;
		this.m.Effects = [
			"Corpse and mutagen drop chances are 20% higher",
			"Enemy mutation chances are 15% higher",
			"Enemy mutants take 10% more damage from skills",
		];
	}
});
