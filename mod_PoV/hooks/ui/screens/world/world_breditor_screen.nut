if (::mods_getRegisteredMod("mod_breditor_legends") == null) return;

::TLW.HooksMod.hook("scripts/ui/screens/world/world_breditor_screen", function(q)
{
	q.prepareyourbgs = @(__original) function()
	{
		local backgrounds = __original();
		foreach (script in ["scripts/skills/backgrounds/pov_caravan_guard_background", "scripts/skills/backgrounds/pov_seer_background"])
		{
			local background = this.new(script);
			local id = background.getID();
			if (!::Legends.Array.any(backgrounds, @(_entry) _entry[0] == id))
			{
				backgrounds.push([id, script, background.getIcon()]);
			}
		}
		backgrounds.sort(@(_a, _b) _a[0] <=> _b[0]);
		return backgrounds;
	}

	q.prepareyourtraits = @(__original) function()
	{
		local traits = __original();
		local readerID = "trait.pov_reader";
		if (!::Legends.Array.any(::Const.CharacterTraits, @(_entry) _entry[0] == readerID)
			&& !::Legends.Array.any(traits, @(_entry) _entry[0] == readerID))
		{
			traits.push([readerID, "scripts/skills/traits/pov_reader_trait"]);
		}
		return traits;
	}

	// Breditor 20.0.1 already adds the background's adjustment. Replace only its base ceiling.
	local breditorBaseMax = {
		Hitpoints = 60,
		Stamina = 100,
		Initiative = 110,
		Bravery = 40,
		MeleeSkill = 57,
		RangedSkill = 42,
		MeleeDefense = 5,
		RangedDefense = 5
	};
	local updateStatLimits = function(_stats)
	{
		if (typeof _stats != "table") return;

		foreach (stat, baseMax in breditorBaseMax)
		{
			if (stat in _stats && "BLimit" in _stats[stat])
			{
				_stats[stat].BLimit += ::Legends.Backgrounds.BaseAttr.Default[stat][1] - baseMax;
			}
		}
	};

	q.queryRosterInformation = @(__original) function(_id = null)
	{
		local result = __original(_id);
		if (typeof result == "table" && "Roster" in result)
		{
			foreach (bro in result.Roster) updateStatLimits(bro);
		}
		else
		{
			updateStatLimits(result);
		}
		return result;
	}

	q.BDUpdateAttributes = @(__original) function(_result)
	{
		local result = __original(_result);
		updateStatLimits(result);
		return result;
	}
});
