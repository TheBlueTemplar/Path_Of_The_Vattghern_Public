::TLW.HooksMod.hook("scripts/skills/perks/perk_fast_adaption", function (q)
{
	q.onTargetHit = @(__original) function (_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor)
	{
		if (_targetEntity != null && this.isKindOf(_targetEntity, "actor"))
		{
			// The hit has already rolled. Legends uses the remaining stacks for the refund, then clears them.
			this.m.Stacks = ::Math.min(1, this.m.Stacks);
		}

		__original(_skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor);
	};
});
