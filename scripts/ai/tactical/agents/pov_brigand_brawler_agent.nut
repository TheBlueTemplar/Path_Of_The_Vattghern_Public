this.pov_brigand_brawler_agent <- this.inherit("scripts/ai/tactical/agents/bandit_melee_agent", {
	m = {},

	function create() {
		this.bandit_melee_agent.create();
		this.m.ID = this.Const.AI.Agent.ID.PovBrigandBrawler;
		this.m.Properties.EngageFlankingMult = 0.85;
	}

	function onAddBehaviors() {
		this.bandit_melee_agent.onAddBehaviors();
		this.removeBehavior(this.Const.AI.Behavior.ID.AttackDefault);
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/pov_ai_brawler_attack"));
	}
});
