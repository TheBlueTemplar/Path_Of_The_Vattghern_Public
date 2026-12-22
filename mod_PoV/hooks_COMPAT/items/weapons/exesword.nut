::TLW.HooksMod.hook("scripts/items/weapons/exesword", function (q) {
	q.create = @(__original) function ()
	{
		__original();
		this.m.RegularDamage = 90;
		this.m.RegularDamageMax = 125;
		this.m.ArmorDamageMult = 1.30;
		this.m.DirectDamageMult = 0.20;
	}
});

::TLW.HooksMod.hook("scripts/items/weapons/named/named_exesword", function (q) {
	q.randomizeValues = @() function ()
	{
		this.m.StaminaModifier = -18;
		this.m.ShieldDamage = 0;
		this.m.RegularDamage = 90;
		this.m.RegularDamageMax = 125;
		this.m.ArmorDamageMult = 1.30;
		this.m.DirectDamageMult = 0.20;
		this.named_weapon.randomizeValues();
	}
});

foreach (path in ["scripts/items/weapons/exesword", "scripts/items/weapons/named/named_exesword"])
{
	::TLW.HooksMod.hook(path, function (q) {
		q.addSkill = @(__original) function (_skill)
		{
			local id = _skill.getID();
			if (id == ::Legends.Actives.getID(::Legends.Active.LegendHew)
				|| id == ::Legends.Actives.getID(::Legends.Active.LegendHarvest)
				|| id == ::Legends.Actives.getID(::Legends.Active.LegendExsanguinate))
			{
				// These attacks use their own base armor ignore, plus the weapon's rolled bonus.
				_skill.m.DirectDamageMult = this.m.DirectDamageMult;
			}

			__original(_skill);
		}
	});
}
