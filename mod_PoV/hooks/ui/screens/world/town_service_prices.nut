local function scalePrice(_price, _rates, _town, _extraRate = 1.0)
{
	return ::Math.round(_price * _rates[::World.Assets.getEconomicDifficulty()] * ::TLW.FactionTraits.serviceRate(_town) * _extraRate);
}

local servicePrice = null;

local function purchaseService(_price, _module, _purchase, _data)
{
	local previousPrice = servicePrice;
	servicePrice = _price;
	try
	{
		local result = _purchase.call(_module, _data);
		servicePrice = previousPrice;
		return result;
	}
	catch (error)
	{
		servicePrice = previousPrice;
		throw error;
	}
}

::TLW.HooksMod.hook("scripts/states/world/asset_manager", function(q)
{
	q.addMoney = @(__original) function (_amount)
	{
		// Training and taxidermy calculate their own debit after applying the service.
		if (servicePrice != null && _amount < 0)
		{
			_amount = -servicePrice;
			servicePrice = null;
		}
		return __original(_amount);
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/world/modules/world_town_screen/town_training_dialog_module", function(q)
{
	q.queryRosterInformation = @(__original) function ()
	{
		local result = __original();
		foreach (bro in result.Roster)
		{
			foreach (training in bro.Training)
			{
				training.price = scalePrice(training.price, ::Const.Difficulty.TrainingPriceMult, ::TLW.FactionTraits.currentTown());
			}
		}
		return result;
	};

	q.onTrain = @(__original) function (_data)
	{
		foreach (bro in this.queryRosterInformation().Roster)
		{
			if (bro.ID != _data[0]) continue;

			foreach (training in bro.Training)
			{
				if (training.id != _data[1]) continue;
				if (::World.Assets.getMoney() < training.price) return null;
				return purchaseService(training.price, this, __original, _data);
			}
			break;
		}
		return null;
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/world/modules/world_town_screen/town_taxidermist_dialog_module", function(q)
{
	q.queryBlueprints = @(__original) function ()
	{
		local result = __original();
		foreach (blueprint in result.Blueprints)
		{
			blueprint.Cost = scalePrice(blueprint.Cost, ::Const.Difficulty.TaxidermistPriceMult, ::TLW.FactionTraits.currentTown());
		}
		return result;
	};

	q.onCraft = @(__original) function (_data)
	{
		local blueprint = ::World.Crafting.getBlueprint(_data.ID);
		if (blueprint == null || !blueprint.isCraftable()) return this.queryBlueprints();

		local price = scalePrice(blueprint.getCost(), ::Const.Difficulty.TaxidermistPriceMult, ::TLW.FactionTraits.currentTown());
		if (::World.Assets.getMoney() < price) return this.queryBlueprints();
		return purchaseService(price, this, __original, _data);
	};
});

::TLW.HooksMod.hook("scripts/entity/world/settlements/buildings/port_building", function(q)
{
	q.getCostTo = @(__original) function (_destination)
	{
		local town = this.getSettlement();
		local pirates = town.hasSituation("situation.pov_pirates") || _destination.hasSituation("situation.pov_pirates");
		return scalePrice(__original(_destination), ::Const.Difficulty.PortFareMult, town, pirates ? 6.0 : 1.0);
	};
});

local rumorPurchase = null;

::TLW.HooksMod.hook("scripts/entity/world/settlement", function(q)
{
	q.getBuyPriceMult = @(__original) function ()
	{
		// The paid-rumor handler uses 20 * the town rate for both checks and payment.
		if (rumorPurchase != null && rumorPurchase.TownID == this.getID())
			return rumorPurchase.Price / 20.0;
		return __original();
	};
});

::TLW.HooksMod.hook("scripts/entity/world/settlements/buildings/tavern_building", function(q)
{
	q.getDrinkPrice = @(__original) function ()
	{
		return scalePrice(__original(), ::Const.Difficulty.TavernPriceMult, this.getSettlement());
	};

	q.getRumorPrice = @(__original) function ()
	{
		local town = this.getSettlement();
		local rate = ::TLW.FactionTraits.townHas(town, ::Const.FactionTrait.Schemer) ? 0.50 : 1.0;
		return scalePrice(__original(), ::Const.Difficulty.TavernPriceMult, town, rate);
	};

	q.getRumor = @(__original) function (_isPaidFor = false)
	{
		if (!_isPaidFor) return __original(false);

		local purchase = { TownID = this.getSettlement().getID(), Price = this.getRumorPrice() };
		local previousPurchase = rumorPurchase;
		rumorPurchase = purchase;
		local professions = ::World.Assets.m.ProfessionEffect;
		local carouser = professions.LegendCarouser;
		// Legends rounds the daily allowance, but uses any positive value to pick better rumors.
		if (carouser == 0 && ::TLW.FactionTraits.townHas(this.getSettlement(), ::Const.FactionTrait.Schemer))
			professions.LegendCarouser = 0.1;
		try
		{
			local result = __original(true);
			rumorPurchase = previousPurchase;
			professions.LegendCarouser = carouser;
			return result;
		}
		catch (error)
		{
			rumorPurchase = previousPurchase;
			professions.LegendCarouser = carouser;
			throw error;
		}
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/world/modules/world_town_screen/town_tavern_dialog_module", function(q)
{
	q.queryData = @(__original) function ()
	{
		local data = __original();
		data.LeftInfo = "Pay for a round to get the patrons to share more news and rumors ([img]gfx/ui/tooltips/money.png[/img]" + data.RumorPrice + ").";
		data.RightInfo = "Pay a round for your mercenaries to get their spirits up ([img]gfx/ui/tooltips/money.png[/img]" + data.DrinkPrice + ").";
		return data;
	};
});
