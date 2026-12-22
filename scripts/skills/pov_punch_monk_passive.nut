this.pov_punch_monk_passive <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		this.m.ID = "special.pov_punch_monk";
		this.m.Type = ::Const.SkillType.Special;
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.IsActive = false;
		this.m.IsHidden = true;
		this.m.IsSerialized = false;
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.HandToHand)) {
			_properties.DamageTotalMult *= 1.40;
		}
	}
});
