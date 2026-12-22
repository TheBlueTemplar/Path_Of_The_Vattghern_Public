this.pov_punch_monk_agent <- this.inherit("scripts/ai/tactical/agents/bandit_melee_agent", {
	m = {},

	function create() {
		this.bandit_melee_agent.create();
		this.m.ID = this.Const.AI.Agent.ID.PovPunchMonk;
		this.m.Properties.EngageFlankingMult = 0.85;
	}

	function onAddBehaviors() {
		this.bandit_melee_agent.onAddBehaviors();
		this.removeBehavior(this.Const.AI.Behavior.ID.AttackDefault);
		this.removeBehavior(this.Const.AI.Behavior.ID.Puncture);
		this.removeBehavior(this.Const.AI.Behavior.ID.KnockOut);
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/pov_ai_punch_monk_attack"));
	}
});
