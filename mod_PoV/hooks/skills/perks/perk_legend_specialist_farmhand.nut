::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_specialist_farmhand", function ( q ) {

	q.m.BonusMelee = 10;
	q.m.BonusDamage = 10;

	q.create = @(__original) function()
	{
		__original();

		this.m.IconMini = "pov_perk_spec_bitchfork_mini";
		this.m.Icon = "ui/perks/pov_perk_spec_bitchfork.png";
		this.m.IconDisabled = "ui/perks/pov_perk_spec_bitchfork_bw.png";
	}

	q.onUpdate = @(__original) function(_properties)
	{
		__original(_properties);
		_properties.Modifiers.Terrain.Farmland += 0.0100;
	}

	q.onAnySkillUsed = @(__original) function(_skill, _targetEntity, _properties)
	{
		//__original(_skill, _targetEntity, _properties);
		this.legend_specialist_abstract.onAnySkillUsed(_skill, _targetEntity, _properties);
		if (!this.onAnySkillUsedSpecialistChecks(_skill))
		{
			return;
		}
		_properties.DamageArmorMult += 0.01 * this.calculateSpecialistBonus(20, _skill.getItem());

		if (!_skill.isAttack() || ::Legends.S.isEntityNullOrDead(_targetEntity) || !_targetEntity.isPlacedOnMap())
		{
			return;
		}

		local actor = this.getContainer().getActor();
		if (_targetEntity.isAlliedWith(actor))
		{
			return;
		}

		local tile = _targetEntity.getTile();
		for (local i = 0; i < 6; ++i)
		{
			if (!tile.hasNextTile(i))
			{
				continue;
			}

			local adjacent = tile.getNextTile(i);
			if (!adjacent.IsOccupiedByActor || ::Math.abs(adjacent.Level - tile.Level) > 1)
			{
				continue;
			}

			local ally = adjacent.getEntity();
			if (ally != null && ally.getID() != actor.getID() && actor.isAlliedWith(ally) && ally.isExertingZoneOfControl())
			{
				_properties.DamageTotalMult *= 1.0 + 0.01 * this.calculateSpecialistBonus(10, _skill.getItem());
				break;
			}
		}
	}
});
