::TLW.HooksMod.hook("scripts/skills/actives/legend_throw_knife_skill", function (q) {

	q.create = @(__original) function ()
	{
		__original();
		this.m.ActionPointCost = 3;
		this.m.FatigueCost = 10;
		this.m.HitChanceBonus -= 5;
	}

	q.onAfterUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		this.m.ActionPointCost = 3;
		if (this.getContainer().hasPerk(::Legends.Perk.LegendAmbidextrous) || _properties.IsSpecializedInDaggers)
		{
			this.m.ActionPointCost = 2;
		}
	}

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill == this)
		{
			_properties.DamageTotalMult *= 1.10;
			_properties.DamageArmorMult *= 1.10;
		}
	}

});
