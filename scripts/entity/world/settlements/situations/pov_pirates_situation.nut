this.pov_pirates_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},

	function create()
	{
		this.situation.create();
		this.m.ID = "situation.pov_pirates";
		this.m.Name = "Pirates!";
		this.m.Description = "Pirates have been preying on ships along this stretch of coast. Fishing boats stay moored, cargo goes undelivered, and some crews haven't come home at all. The few captains still willing to sail charge dearly for guards and bribes. Word is that a few of the raiders are ashore and looking for a different line of work.";
		this.m.Icon = "ui/settlement_status/pov_pirates_situation.png";
		this.m.ValidDays = 4;
		this.m.IsStacking = false;
	}

	function getTooltip()
	{
		local tooltip = this.situation.getTooltip();
		local red = this.Const.UI.Color.NegativeValue;
		tooltip.push({
			id = 8,
			type = "text",
			icon = "ui/icons/pov_situation_food.png",
			text = "Food costs [color=" + red + "]30% more[/color] to buy and sells for [color=" + red + "]30% less[/color], on top of the general price changes."
		});
		tooltip.push({
			id = 9,
			type = "text",
			icon = "ui/icons/buildings/harbor.png",
			text = "Travelling from and to this settlement by sea costs [color=" + red + "]+500%[/color]."
		});
		return tooltip;
	}

	function onAdded(_settlement)
	{
		_settlement.resetShop();
		_settlement.resetRoster(true);
	}

	function onRemoved(_settlement)
	{
		_settlement.resetShop();
	}

	function onUpdate(_modifiers)
	{
		_modifiers.BuyPriceMult *= 1.10;
		_modifiers.SellPriceMult *= 0.90;
		_modifiers.FoodRarityMult *= 0.50;
	}

	function onUpdateDraftList(_draftList)
	{
		::Legends.Array.extend(_draftList, ::Legends.Background.Fisherman, 6);
		::Legends.Array.extend(_draftList, ::Legends.Background.Raider, 4);
	}
});
