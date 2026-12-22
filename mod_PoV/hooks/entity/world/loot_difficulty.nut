local function scaleLootAmount( _entity, _amount, _rates )
{
	local locationType = ::Const.World.LocationType;
	local isCamp = _entity.isLocation() && _entity.isLocationType(locationType.Lair)
		&& !_entity.isLocationType(locationType.Unique);
	if ((!isCamp && !_entity.isParty()) || _entity.isAlliedWithPlayer()) return _amount;

	// The original drop methods apply LootScale and round the final amount.
	return _amount * _rates[::World.Assets.getEconomicDifficulty()];
}

::TLW.HooksMod.hook("scripts/entity/world/world_entity", function(q)
{
	q.dropMoney = @(__original) function ( _amount, _lootTable )
	{
		return __original(scaleLootAmount(this, _amount, ::Const.Difficulty.LootCrownsMult), _lootTable);
	};

	q.dropMedicine = @(__original) function ( _amount, _lootTable )
	{
		return __original(scaleLootAmount(this, _amount, ::Const.Difficulty.LootMedicineMult), _lootTable);
	};

	q.dropAmmo = @(__original) function ( _amount, _lootTable )
	{
		return __original(scaleLootAmount(this, _amount, ::Const.Difficulty.LootAmmoMult), _lootTable);
	};

	q.dropArmorParts = @(__original) function ( _amount, _lootTable )
	{
		return __original(scaleLootAmount(this, _amount, ::Const.Difficulty.LootArmorPartsMult), _lootTable);
	};
});
