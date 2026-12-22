local draftContext = null;

::TLW.HooksMod.hook("scripts/entity/world/settlement", function(q)
{
	q.updateRoster = @(__original) function (_force = false)
	{
		local owner = this.getOwner();
		local weights = ::TLW.FactionTraits.recruitWeights(owner);
		if (weights.len() == 0) return __original(_force);

		local modifiers = this.m.Modifiers;
		local recruitsMult = modifiers.RecruitsMult;
		local previousDraft = draftContext;
		draftContext = { Settlement = this, Weights = weights, Drafts = {} };
		if (::TLW.FactionTraits.has(owner, ::Const.FactionTrait.Tyrant)) modifiers.RecruitsMult *= 0.80;
		try
		{
			local result = __original(_force);
			draftContext = previousDraft;
			modifiers.RecruitsMult = recruitsMult;
			return result;
		}
		catch (error)
		{
			draftContext = previousDraft;
			modifiers.RecruitsMult = recruitsMult;
			throw error;
		}
	};
});

::TLW.HooksMod.hook("scripts/entity/tactical/player", function(q)
{
	q.setStartValuesEx = @(__original) function (_backgrounds, _addTraits = true, _gender = -1, _addEquipment = true)
	{
		if (draftContext == null) return __original(_backgrounds, _addTraits, _gender, _addEquipment);
		local id = this.getID();
		local roster = ::World.getRoster(draftContext.Settlement.getID());
		if (!::Legends.Array.any(roster.getAll(), @(bro) bro.getID() == id))
			return __original(_backgrounds, _addTraits, _gender, _addEquipment);

		// At this point the town, situations, and origin have finished building the draft.
		local counts = {};
		local order = [];
		foreach (entry in _backgrounds)
		{
			if (!(entry in counts))
			{
				counts[entry] <- 0;
				order.push(entry);
			}
			++counts[entry];
		}

		local draft = [];
		foreach (entry in order)
		{
			local rates = draftContext.Drafts;
			if (!(entry in rates))
			{
				local background = typeof entry == "integer" ? ::Legends.Backgrounds.new(entry)
					: ::new("scripts/skills/backgrounds/" + entry);
				local rate = 100;
				if (background != null)
				{
					foreach (type, change in draftContext.Weights)
						if (background.isBackgroundType(type)) rate += change;
				}
				rates[entry] <- rate;
			}

			local count = ::Math.max(1, counts[entry] * rates[entry] / 100);
			for (local i = 0; i < count; ++i) draft.push(entry);
		}
		return __original(draft, _addTraits, _gender, _addEquipment);
	};
});
