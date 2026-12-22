this.pov_rogue_vattghern_agent <- this.inherit("scripts/ai/tactical/agents/bounty_hunter_melee_agent", {
	m = {},

	function create() {
		this.bounty_hunter_melee_agent.create();
		this.m.ID = ::Const.AI.Agent.ID.PovRogueVattghern;
	}

	function onAddBehaviors() {
		this.bounty_hunter_melee_agent.onAddBehaviors();
		this.removeBehavior(::Const.AI.Behavior.ID.AttackDefault);
		this.removeBehavior(::Const.AI.Behavior.ID.Distract);
		this.removeBehavior(::Const.AI.Behavior.ID.Shieldwall);
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/pov_ai_vattghern_combat"));
	}
});
