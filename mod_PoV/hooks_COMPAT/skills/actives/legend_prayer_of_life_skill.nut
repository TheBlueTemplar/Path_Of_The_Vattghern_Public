::TLW.HooksMod.hook("scripts/skills/actives/legend_prayer_of_hope_skill", function ( q ) {

	q.create = @(__original) function()
	{	
		__original();
		this.m.ActionPointCost = 5;
		//this.m.FatigueCost = 25;
	}

	q.onUse = @(__original) function(_user, _targetTile)
	{
		local myTile = _user.getTile();
		local actors = this.Tactical.Entities.getAllInstancesAsArray();
		local bonus = _user.getCurrentProperties().Bravery * 0.20;

		foreach( a in actors )
		{
			if (a.getID() == _user.getID())
			{
				continue;
			}

			if (myTile.getDistanceTo(a.getTile()) > 1)
			{
				continue;
			}

			if (a.getFaction() == _user.getFaction())
			{
				if (!a.getFlags().has("cultist") && !::Legends.Effects.has(a, ::Legends.Effect.LegendPrayerOfHope))
				{
					::Legends.Effects.grant(a, ::Legends.Effect.LegendPrayerOfHope, @(_effect) _effect.setHeal(bonus));
				}
			}

			if (a.getFlags().has("undead") && !a.getFlags().has("ghoul"))
			{
				if (!::Legends.Effects.has(a, ::Legends.Effect.LegendDisintegrating))
				{
					::Legends.Effects.grant(a, ::Legends.Effect.LegendDisintegrating, function (_effect) {
						if ("Damage" in _effect.m)
							_effect.m.Damage = bonus * 0.75;
					});
				}
			}
		}

		return true;
	}

});	