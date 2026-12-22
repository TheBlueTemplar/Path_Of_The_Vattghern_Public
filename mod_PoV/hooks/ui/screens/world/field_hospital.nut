local function hasFieldHospital()
{
	if (!("State" in ::World) || ::World.State == null) return false;

	local town = ::World.State.getCurrentTown();
	return town != null && !town.isSouthern() && town.hasBuilding("building.temple")
		&& town.hasSituation("situation.pov_field_hospital");
}

::TLW.HooksMod.hook("scripts/skills/injury/injury", function(q)
{
	q.getPrice = @(__original) function ()
	{
		local difficulty = ::World.Assets.getEconomicDifficulty();
		local price = __original() * ::Const.Difficulty.InjuryTreatmentPriceMult[difficulty]
			* ::TLW.FactionTraits.serviceRate(::TLW.FactionTraits.currentTown());
		if (!hasFieldHospital()) return ::Math.round(price);

		local town = ::World.State.getCurrentTown();
		local companyRate = ::World.Assets.getBuyPriceMult();
		local townRate = town.getBuyPriceMult();
		// Cap the local markup while keeping any better rate the company already has.
		local markup = companyRate > 0.0 ? ::Math.maxf(1.0, townRate / companyRate) : 1.0;
		return ::Math.round(price * 0.65 / markup);
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/world/modules/world_town_screen/town_temple_dialog_module", function(q)
{
	q.queryRosterInformation = @(__original) function ()
	{
		local data = __original();
		if (data != null && hasFieldHospital())
		{
			data.SubTitle = "Field Hospital: 35% off injury treatment and 1 day faster recovery";
		}
		return data;
	};

	q.onTreatInjury = @(__original) function (_data)
	{
		if (!hasFieldHospital()) return __original(_data);

		local bro = ::Tactical.getEntityByID(_data[0]);
		local injury = bro.getSkills().getSkillByID(_data[1]);
		local earnsBonus = injury != null && injury.isTreatable() && !injury.isTreated();
		local result = __original(_data);
		if (earnsBonus && injury.isTreated())
		{
			// Legends uses this timestamp for recovery and saves it with the injury.
			injury.m.TimeApplied -= ::World.getTime().SecondsPerDay;
		}
		return result;
	};
});
