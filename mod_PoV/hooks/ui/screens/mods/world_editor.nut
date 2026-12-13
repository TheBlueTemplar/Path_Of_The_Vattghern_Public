if (::mods_getRegisteredMod("mod_world_editor_legends") == null) return;

::TLW.HooksMod.hook("scripts/mods/world_editor_data_helper", function(q)
{
	q.convertTroopTemplateToUIData = @(__original) function(_type = null)
	{
		local templates = __original(_type);
		switch (_type)
		{
			case "bandit":
				templates.extend(["PovForsaken", "HostileMercenaries"].filter(@(_index, _key) templates.find(_key) == null));
				break;
			case "necromancer":
				if (templates.find("PovFleshGolems") == null) templates.push("PovFleshGolems");
				break;
		}
		return templates;
	}
});

::TLW.HooksMod.hook("scripts/ui/screens/mods/world_editor_screen", function(q)
{
	q.onAddNewContract = @(__original) function(_script)
	{
		if (_script == "scripts/contracts/contracts/destroy_forsaken_location_contract")
		{
			local bandits = ::World.FactionManager.getFactionOfType(::Const.FactionType.Bandits);
			if (bandits == null || !::Legends.Array.any(bandits.getSettlements(), @(_location) _location.getTypeID() == "location.pov_bandit_ruins"))
			{
				this.log("The Forsaken hunt requires a Forsaken camp on the map.");
				return null;
			}
		}
		return __original(_script);
	}
});
