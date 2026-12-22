this.pov_field_hospital_situation <- this.inherit("scripts/entity/world/settlements/situations/situation", {
	m = {},

	function create()
	{
		this.situation.create();
		this.m.ID = "situation.pov_field_hospital";
		this.m.Name = "Field Hospital";
		this.m.Description = "Due to the recent conflicts and raids, the temple dedicated more resources for the wounded. Monks and surgeons work by candlelight, and the apothecaries are bringing in what supplies they can. Medicine is scarce at the market, but the temple is offering cheaper treatment and thanks to their great effort its patients recover sooner.";
		this.m.Icon = "ui/settlement_status/pov_field_hospital_situation.png";
		this.m.ValidDays = 4;
		this.m.IsStacking = false;
	}

	function getTooltip()
	{
		local tooltip = this.situation.getTooltip();
		tooltip.push({
			id = 8,
			type = "text",
			icon = "ui/icons/pov_situation_medicine.png",
			text = "Temple injury treatment costs [color=" + this.Const.UI.Color.PositiveValue + "]35% less[/color] and shortens recovery by [color=" + this.Const.UI.Color.PositiveValue + "]1 additional day[/color]."
		});
		return tooltip;
	}

	function onAdded(_settlement)
	{
		_settlement.resetShop();
		_settlement.resetRoster(true);
	}

	function onUpdate(_modifiers)
	{
		_modifiers.RecruitsMult *= 1.20;
		_modifiers.MedicalPriceMult *= 2.0;
		_modifiers.MedicalRarityMult *= 0.50;
	}

	function onUpdateDraftList(_draftList)
	{
		::Legends.Array.extend(_draftList, ::Legends.Background.Monk, 6);
		::Legends.Array.extend(_draftList, ::Legends.Background.Anatomist, 4);
		::Legends.Array.extend(_draftList, ::Legends.Background.LegendSurgeon, 2);
		_draftList.push(::Legends.Background.LegendInventor);
	}
});
