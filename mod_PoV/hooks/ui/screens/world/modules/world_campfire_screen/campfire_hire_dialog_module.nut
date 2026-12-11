::TLW.HooksMod.hook("scripts/ui/screens/world/modules/world_campfire_screen/campfire_hire_dialog_module", function (q)
{
	q.queryHireInformation = @(__original) function ()
	{
		local result = __original();
		local retinue = this.World.Retinue;
		local chosen = retinue.getPoVChosenCampUpgrades();
		if (chosen.len() < ::TLW.CampUpgradePurchaseLimit) return result;

		foreach (entry in result.Roster)
		{
			if (entry.ID in chosen || retinue.getPoVCampUpgradeSlot(entry.ID) == null) continue;

			entry.IsUnlocked = false;
			entry.PoVPurchaseLimitReached <- true;
			entry.Requirements.push({
				Text = "You have reached the limit of " + ::TLW.CampUpgradePurchaseLimit + " camping upgrades.",
				IsSatisfied = false,
				NotImportant = false
			});
		}

		return result;
	};

	q.onHireFollower = @(__original) function (_followerID)
	{
		local retinue = this.World.Retinue;
		if (retinue.getPoVCampUpgradeSlot(_followerID) == null) return __original(_followerID);

		local chosen = retinue.getPoVChosenCampUpgrades();
		if (!(_followerID in chosen) && chosen.len() >= ::TLW.CampUpgradePurchaseLimit)
		{
			return {
				Result = this.Const.UI.Error.RosterEntryNotFound,
				Assets = null,
				PoVPurchaseLimitMessage = "You cannot buy any more camping upgrades. Your company can choose up to " + ::TLW.CampUpgradePurchaseLimit + ", and purchases are final."
			};
		}

		local result = __original(_followerID);
		if (result.Result == 0)
		{
			chosen[_followerID] <- true;
			foreach (id, _ in chosen) ::World.Flags.add("PoVCampUpgradePurchased." + id);
		}
		return result;
	};
});
