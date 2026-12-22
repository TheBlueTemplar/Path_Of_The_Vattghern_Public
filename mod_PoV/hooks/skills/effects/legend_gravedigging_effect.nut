::TLW.HooksMod.hook("scripts/skills/effects/legend_gravedigging_effect", function (q) {

	q.getCorpses = @(__original) function ()
	{
		local weapon = this.getContainer().getActor().getMainhandItem();
		local bonus = __original();
		return weapon != null && weapon.getID() == "weapon.legend_shovel" ? bonus : ::Math.min(5, bonus);
	}
});
