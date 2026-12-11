::TLW.HooksMod.hook("scripts/items/weapons/ancient/legend_decorated_sword", function (q) {

	q.onEquip = @(__original) function ()
	{
		__original();
		::Legends.Actives.remove(this, ::Legends.Active.Puncture); // Remove legacy Puncture
		::Legends.Actives.remove(this, ::Legends.Active.LegendHalfsword); // Use PoV's thrust-based Halfsword instead
		local thrust = this.new("scripts/skills/actives/thrust"); // Add PoV's new one
		thrust.m.IsSword = true;
		this.addSkill(thrust);
	}
	
});

