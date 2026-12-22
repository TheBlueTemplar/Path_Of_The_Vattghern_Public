this.pov_legendary_enemy_dog <- this.inherit("scripts/skills/skill", {
	m = {},

	function create()
	{
		this.m.ID = "special.pov_legendary_enemy_dog";
		this.m.Type = ::Const.SkillType.Special;
		this.m.IsHidden = true;
		this.m.IsSerialized = false;
	}

	function onUpdate(_properties)
	{
		_properties.MeleeSkill += 5;
		_properties.Hitpoints += 15;
		_properties.Initiative += 10;
		_properties.DamageRegularMin += 5;
		_properties.DamageRegularMax += 5;
		_properties.MeleeDefense += 2;
		_properties.RangedDefense += 2;
	}
});
