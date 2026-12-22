::TLW.updateLegendaryDogBattleForged <- function (_actor, _hasArmor)
{
	local skills = _actor.getSkills();
	if (_hasArmor && skills.hasSkill("special.pov_legendary_enemy_dog"))
	{
		if (!skills.hasPerk(::Legends.Perk.BattleForged))
		{
			_actor.m.PovDogBattleForged = true;
			::Legends.Perks.grant(_actor, ::Legends.Perk.BattleForged);
		}
	}
	else if (_actor.m.PovDogBattleForged)
	{
		_actor.m.PovDogBattleForged = false;
		::Legends.Perks.remove(_actor, ::Legends.Perk.BattleForged);
	}
};

::TLW.HooksMod.hook("scripts/entity/tactical/actor", function (q) {
	q.m.PovDogBattleForged <- false;

	q.onFactionChanged = @(__original) function ()
	{
		__original();
		local breed = this.getType();
		if (breed != ::Const.EntityType.Wardog && breed != ::Const.EntityType.ArmoredWardog
			&& breed != ::Const.EntityType.Warhound && breed != ::Const.EntityType.LegendSighthound
			&& breed != ::Const.EntityType.LegendArmoredSighthound)
		{
			return;
		}

		local skills = this.getSkills();
		local id = "special.pov_legendary_enemy_dog";
		if (this.Tactical.isActive() && ::World.Assets != null
			&& ::World.Assets.getCombatDifficulty() == ::Const.Difficulty.Legendary
			&& this.getFaction() > ::Const.Faction.PlayerAnimals && !this.isAlliedWithPlayer())
		{
			if (!skills.hasSkill(id))
			{
				skills.add(this.new("scripts/skills/special/pov_legendary_enemy_dog"));
			}
		}
		else if (skills.hasSkill(id))
		{
			skills.removeByID(id);
		}

		local armor = this.getItems().getItemAtSlot(::Const.ItemSlot.Body);
		::TLW.updateLegendaryDogBattleForged(this, armor != null);
	}
});
