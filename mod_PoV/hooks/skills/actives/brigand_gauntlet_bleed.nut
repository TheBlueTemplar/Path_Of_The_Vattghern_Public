::TLW.HooksMod.hook("scripts/skills/actives/hand_to_hand", function (q) {
	q.onTargetHit = @(__original) function (_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor)
	{
		__original(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor);
		if (_skill != this || _damageInflictedHitpoints <= 0 || ::Legends.S.isEntityNullOrDead(_targetEntity)
			|| ::MSU.isKindOf(_targetEntity, "lindwurm_tail") || _targetEntity.getCurrentProperties().IsImmuneToBleeding)
		{
			return;
		}

		local actor = this.getContainer().getActor();
		local accessory = actor.getItems().getItemAtSlot(::Const.ItemSlot.Accessory);
		if (accessory == null || accessory.getID() != "accessory.pov_brigand_gauntlet")
		{
			return;
		}

		::Legends.Effects.grant(_targetEntity, ::Legends.Effect.Bleeding, function (_effect) {
			if (actor.getFaction() == ::Const.Faction.Player)
			{
				_effect.setActor(actor);
			}
			_effect.setDamage(2);
		});
	}
});
