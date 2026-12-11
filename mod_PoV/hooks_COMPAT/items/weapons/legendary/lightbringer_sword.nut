::TLW.HooksMod.hook("scripts/items/weapons/legendary/lightbringer_sword", function (q) {

	q.onEquip = @(__original) function ()
	{
		__original();
		::Legends.Actives.remove(this, ::Legends.Active.LegendHalfsword);
		local thrust = this.new("scripts/skills/actives/thrust");
		thrust.m.IsSword = true;
		this.addSkill(thrust);
	}

});
