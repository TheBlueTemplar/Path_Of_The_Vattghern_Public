::TLW.HooksMod.hook("scripts/entity/world/settlements/buildings/building", function(q)
{
	q.addStock = @(__original) function (_list, _stash, _priceMult, _allowDamagedEquipment = false, _offBookDeal = false)
	{
		local modifiers = this.getSettlement().getModifiers();
		// Legends reads MedicalPriceMult for the stock roll. Use the actual stock modifier there.
		local price = modifiers.MedicalPriceMult;
		modifiers.MedicalPriceMult = modifiers.MedicalRarityMult;
		local result;
		try
		{
			result = __original(_list, _stash, _priceMult, _allowDamagedEquipment, _offBookDeal);
		}
		catch (error)
		{
			modifiers.MedicalPriceMult = price;
			throw error;
		}
		modifiers.MedicalPriceMult = price;
		return result;
	};
});
