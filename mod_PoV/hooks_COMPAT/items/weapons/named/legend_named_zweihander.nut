::TLW.HooksMod.hook("scripts/items/weapons/named/legend_named_longsword", function (q) {

	q.onEquip = @(__original) function ()
	{
		__original();
		::Legends.Actives.remove(this, ::Legends.Active.Puncture); // Remove legacy Puncture
		::Legends.Actives.remove(this, ::Legends.Active.LegendHalfsword); // Use PoV's thrust-based Halfsword instead
		local thrust = this.new("scripts/skills/actives/thrust"); // Add PoV's new one
		thrust.m.IsGreatSword = true;
		this.addSkill(thrust);

		::Legends.Actives.grant(this, ::Legends.Active.Hammer, function (_skill) {
			_skill.m.IsMordhau = true;
			_skill.m.IsGreatMordhau = true;
		}.bindenv(this));
	}
	
});

