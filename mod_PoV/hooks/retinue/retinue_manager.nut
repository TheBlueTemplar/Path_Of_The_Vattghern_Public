::TLW.HooksMod.hook("scripts/retinue/retinue_manager", function (q)
{
	q.getPoVCampUpgradeSlot <- function (_id)
	{
		if (_id == ::TLW.MutagenResearchID) return ::TLW.MutagenResearchSlot;

		local ids = [];
		foreach (id in ::Legends.Camp.Upgrades) ids.push(id);
		ids.sort();
		return ids.find(_id);
	};

	q.getPoVChosenCampUpgrades <- function ()
	{
		local ids = [::TLW.MutagenResearchID];
		foreach (id in ::Legends.Camp.Upgrades) ids.push(id);

		local chosen = {};
		foreach (id in ids)
		{
			if (::World.Flags.has("PoVCampUpgradePurchased." + id) || this.m.OwnedFollowerIDs.find(id) != null)
			{
				chosen[id] <- true;
			}
		}

		foreach (follower in this.m.Slots)
		{
			if (follower != null && ids.find(follower.getID()) != null)
			{
				chosen[follower.getID()] <- true;
			}
		}

		return chosen;
	};

	q.ensurePoVResearchSlot <- function ()
	{
		if (this.m.Slots.len() <= ::TLW.MutagenResearchSlot)
		{
			this.m.Slots.resize(::TLW.MutagenResearchSlot + 1);
		}
	};

	q.create = @(__original) function ()
	{
		__original();
		this.ensurePoVResearchSlot();
	};

	q.clear = @(__original) function ()
	{
		__original();
		this.ensurePoVResearchSlot();
	};

	q.getCurrentFollowersForUI = @(__original) function ()
	{
		local result = __original();
		local researchSlot = ::TLW.MutagenResearchSlot;
		local researchID = ::TLW.MutagenResearchID;
		if (result.len() <= researchSlot) result.resize(researchSlot + 1);

		local research = null;
		if (this.hasFollower(researchID))
		{
			if (researchSlot < this.m.Slots.len()) research = this.m.Slots[researchSlot];
			if (research == null || research.getID() != researchID) research = this.getFollower(researchID);
		}
		result[researchSlot] = research == null ? null : {
			Image = research.getImage(),
			ID = researchID,
			Slot = researchSlot
		};

		if (this.getPoVChosenCampUpgrades().len() >= ::TLW.CampUpgradePurchaseLimit)
		{
			for (local i = 0; i < researchSlot; ++i)
			{
				if (result[i] != null && "ID" in result[i] && result[i].ID == "locked") result[i] = null;
			}
			return result;
		}

		// Once all ten camp slots are occupied, the Workshop still opens the shared list.
		if (research == null && this.m.Slots.slice(0, researchSlot).find(null) == null)
		{
			local workshopSlot = this.getPoVCampUpgradeSlot("upgrade.workshop");
			result[workshopSlot].PoVOpenUpgradeList <- true;
		}

		return result;
	};

	q.setFollower = @(__original) function (_slot, _follower)
	{
		local id = _follower.getID();
		local slot = this.getPoVCampUpgradeSlot(id);
		if (slot == null)
		{
			__original(_slot, _follower);
			return;
		}

		this.m.Slots[slot] = _follower;
		if (this.m.OwnedFollowerIDs.find(id) == null)
		{
			this.m.OwnedFollowerIDs.push(id);
		}
		_follower.setOwned();
		this.update();

		local legendsSlots = this.m.Slots.slice(0, ::TLW.MutagenResearchSlot);
		local fullHouse = legendsSlots.find(null) == null;
		this.updateAchievement(fullHouse ? "FullHouse" : "CampfireCompany", 1, 1);
	};

	q.onDeserialize = @(__original) function (_in)
	{
		__original(_in);

		// Legends saves entries by ID but restores them to their old positions.
		local savedSlots = this.m.Slots;
		this.m.Slots = array(savedSlots.len());
		foreach (follower in savedSlots)
		{
			if (follower == null) continue;

			local slot = this.getPoVCampUpgradeSlot(follower.getID());
			if (slot != null) this.m.Slots[slot] = follower;
		}

		foreach (index, follower in savedSlots)
		{
			if (follower == null || this.getPoVCampUpgradeSlot(follower.getID()) != null) continue;

			if (index > ::TLW.MutagenResearchSlot) this.m.Slots[index] = follower;
			else this.m.Slots.push(follower);
		}

		local id = ::TLW.MutagenResearchID;
		local slot = ::TLW.MutagenResearchSlot;
		if (this.m.Slots[slot] == null && this.m.OwnedFollowerIDs.find(id) != null)
		{
			this.m.Slots[slot] = this.getFollower(id);
		}
		if (this.m.Slots[slot] != null)
		{
			if (this.m.OwnedFollowerIDs.find(id) == null) this.m.OwnedFollowerIDs.push(id);
			this.m.Slots[slot].setOwned();
		}
	};
});
