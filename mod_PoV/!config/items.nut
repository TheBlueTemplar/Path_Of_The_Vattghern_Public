// Item Types Extensions
this.Const.Items.AmmoType.SlingStones <- 1410;

::TLW.isPoVSlingShot <- function (_skill)
{
	if (_skill == null) return false;

	local id = _skill.getID();
	return id == ::Legends.Actives.getID(::Legends.Active.SlingStone)
		|| id == ::Legends.Actives.getID(::Legends.Active.LegendSlingHeavyStone);
};

::TLW.didUsePoVSlingAmmo <- function (_skill, _ammo)
{
	return ::TLW.isPoVSlingShot(_skill) && "PoVSlingShotAmmo" in _skill.m && _skill.m.PoVSlingShotAmmo == _ammo;
};

::TLW.appliesPoVSlingAmmo <- function (_skill, _ammo)
{
	if (!::TLW.isPoVSlingShot(_skill)) return false;

	if ("PoVResolvingSlingShot" in _skill.m && _skill.m.PoVResolvingSlingShot)
	{
		return ::TLW.didUsePoVSlingAmmo(_skill, _ammo);
	}

	return _ammo.getAmmo() > 0;
};

// Named Items Arrays Extensions

// Named Melee Weapons
::Const.Items.NamedMeleeWeapons.push("weapons/named/pov_whip_mace_named");
::Const.Items.NamedMeleeWeapons.push("weapons/named/pov_named_rough_staff");
// Named Shields
::Const.Items.NamedShields.push("shields/named/pov_named_steel_buckler_shield");
	// Named Shields, specific categories
::Const.Items.NamedBanditShields.push("shields/named/pov_named_steel_buckler_shield");
// Named Ranged Weapons
::Const.Items.NamedRangedWeapons.push("weapons/named/pov_named_goblin_spiked_balls");
::Const.Items.NamedRangedWeapons.push("weapons/named/pov_named_feuerbuchse");
::Const.Items.NamedRangedWeapons.push("weapons/named/pov_named_feuerspeier");
// Named Goblin Weapons
::Const.Items.NamedGoblinWeapons.push("weapons/named/pov_named_goblin_spiked_balls");
