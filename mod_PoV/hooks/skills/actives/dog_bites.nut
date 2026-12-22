local bites = [
	["scripts/skills/actives/wardog_bite", 0.50, 0.15],
	["scripts/skills/actives/warhound_bite", 0.60, 0.20],
	["scripts/skills/actives/legend_sighthound_bite_skill", 0.45, 0.15]
];

foreach (bite in bites)
{
	local armorEffectiveness = bite[1];
	local armorIgnore = bite[2];
	::TLW.HooksMod.hook(bite[0], function (q) {
		q.create = @(__original) function ()
		{
			__original();
			this.m.DirectDamageMult = armorIgnore;
		}

		q.onUpdate = @(__original) function (_properties)
		{
			__original(_properties);
			_properties.DamageRegularMin += 5;
			_properties.DamageRegularMax += 5;
			_properties.DamageArmorMult *= armorEffectiveness / 0.40;
		}
	});
}
