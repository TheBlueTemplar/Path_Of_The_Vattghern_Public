// Legends replaces getCost in its legacy base hook, so wrap it in the same hook chain.
::mods_hookBaseClass("retinue/follower", function (_follower)
{
	while (!("ID" in _follower.m)) _follower = _follower[_follower.SuperName];

	local getCost = _follower.getCost;
	_follower.getCost = function ()
	{
		local cost = getCost.call(this);
		if (cost <= 0) return cost;

		local multiplier = ::Const.Difficulty.RetinuePriceMult[::World.Assets.getEconomicDifficulty()];
		return ::Math.round(cost * multiplier);
	};
});
