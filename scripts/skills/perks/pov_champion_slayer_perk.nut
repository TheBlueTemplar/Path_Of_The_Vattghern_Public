this.pov_champion_slayer_perk <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.PovChampionSlayer);
	}

	function onUpdate( _properties )
	{
		_properties.Modifiers.Training += 0.20;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties)
	{
		if (_targetEntity != null)
		{
			if(_targetEntity.m.IsMiniboss == true)
			{
				_properties.SignIntensity += 0.15;
				_properties.DamageTotalMult *= 1.15;
				_properties.MeleeSkillMult *= 1.15;
				_properties.RangedSkillMult *= 1.15;
			}
		}
	}

});

