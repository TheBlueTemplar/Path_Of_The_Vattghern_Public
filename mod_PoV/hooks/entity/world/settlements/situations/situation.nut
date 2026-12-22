::TLW.SituationTooltip <- { UnregisteredRecruitNames = {} };

::TLW.SituationTooltip.getModifierInfo <- function (_key)
{
	local info = null;
	switch (_key)
	{
		case "PriceMult":
			info = { Name = "Buying and Selling Prices", Icon = "money", Kind = "cost" };
			break;
		case "BuyPriceMult":
			info = { Name = "Buying Prices", Icon = "money", Kind = "cost" };
			break;
		case "SellPriceMult":
			info = { Name = "Selling Prices", Icon = "money", Kind = "income" };
			break;
		case "FoodPriceMult":
			info = { Name = "Food Value", Icon = "food", Kind = "cost" };
			break;
		case "MedicalPriceMult":
			info = { Name = "Medicine Value", Icon = "medicine", Kind = "cost" };
			break;
		case "BuildingPriceMult":
			info = { Name = "Building Materials Value", Icon = "wood", Kind = "cost" };
			break;
		case "IncensePriceMult":
			info = { Name = "Incense Value", Icon = "bag", Kind = "cost" };
			break;
		case "BeastPartsPriceMult":
			info = { Name = "Beast Parts Value", Icon = "beast", Kind = "cost" };
			break;
		case "PovMutagenPriceMult":
			info = { Name = "Mutagen Value", Icon = "mutagen", Kind = "income" };
			break;
		case "PoVCorpsePriceMult":
			info = { Name = "Corpse Items Value", Icon = "corpse", Kind = "income" };
			break;
		case "RarityMult":
			info = { Name = "Available Items for sale", Icon = "bag", Kind = "stock" };
			break;
		case "FoodRarityMult":
			info = { Name = "Food Items Availability", Icon = "food", Kind = "stock" };
			break;
		case "MedicalRarityMult":
			info = { Name = "Medicine Availability", Icon = "medicine", Kind = "stock" };
			break;
		case "MineralRarityMult":
			info = { Name = "Available Minerals", Icon = "mineral", Kind = "stock" };
			break;
		case "BuildingRarityMult":
			info = { Name = "Available Building Materials", Icon = "wood", Kind = "stock" };
			break;
		case "RecruitsMult":
			info = { Name = "Available Recruits", Icon = "person", Kind = "amount" };
			break;
		case "StablesMult":
			info = { Name = "Available Animals", Icon = "beast", Kind = "amount" };
			break;
	}
	return info;
}

::TLW.SituationTooltip.getIconPath <- function (_icon)
{
	return "ui/icons/pov_situation_" + _icon + ".png";
}

::TLW.SituationTooltip.removeLegendsRows <- function (_tooltip)
{
	local ret = [];
	foreach (entry in _tooltip)
	{
		local remove = false;
		if (entry != null && "text" in entry)
		{
			local text = entry.text;
			if (text != null && "id" in entry)
			{
				local isModifierSummary = text.find("Increases ") == 0 || text.find("Decreases ") == 0;
				local isRecruitSummary = text.find("More likely recruits: ") == 0;
				remove = (entry.id == 10 && isModifierSummary) || (entry.id == 11 && isRecruitSummary);
			}
		}
		if (!remove)
		{
			ret.push(entry);
		}
	}
	return ret;
}

::TLW.SituationTooltip.getEffectLine <- function (_name, _kind, _base, _current)
{
	if (_base == 0.0)
	{
		return null;
	}
	local ratio = _current / _base;
	local change = ::Math.round((ratio - 1.0) * 100.0);
	if (change == 0)
	{
		return null;
	}

	local higherIsBetter = _kind == "income" || _kind == "stock" || _kind == "amount";
	local isPositive = higherIsBetter ? change > 0 : change < 0;
	local color = isPositive ? ::Const.UI.Color.PositiveValue : ::Const.UI.Color.NegativeValue;
	local verb = change > 0 ? "increased" : "reduced";
	local magnitude = change > 0 ? change : -change;
	return _name + " " + verb + " by [color=" + color + "]" + magnitude + "%[/color]";
}

::TLW.SituationTooltip.getRecruitName <- function (_background)
{
	local definitions = ::Legends.Backgrounds.BackgroundDefObjects;
	if (typeof _background == "integer")
	{
		return _background in definitions ? definitions[_background].Name : null;
	}
	if (typeof _background != "string")
	{
		return null;
	}

	local script = _background.find("scripts/") == 0 ? _background : "scripts/skills/backgrounds/" + _background;
	if (script.slice(-4) == ".nut")
	{
		script = script.slice(0, -4);
	}

	local hash = ::IO.scriptHashByFilename(script);
	if (hash == null)
	{
		return null;
	}
	if (hash in definitions)
	{
		return definitions[hash].Name;
	}

	if (!(script in this.UnregisteredRecruitNames))
	{
		local background = ::new(script);
		this.UnregisteredRecruitNames[script] <- background != null ? background.getNameOnly() : null;
	}
	return this.UnregisteredRecruitNames[script];
}

::TLW.SituationTooltip.getRecruitNames <- function (_situation)
{
	local names = [];
	// Mirage Sightings rolls for its recruit, so its hook supplies a stable tooltip note.
	if (_situation.getID() == "situation.mirage_sightings")
	{
		return names;
	}

	local draft = [];
	_situation.onUpdateDraftList(draft);
	local seen = {};
	foreach (background in draft)
	{
		if (background in seen)
		{
			continue;
		}
		seen[background] <- true;

		local name = this.getRecruitName(background);
		if (name != null && name.len() > 0 && names.find(name) == null)
		{
			names.push(name);
		}
	}
	return names;
}

::TLW.SituationTooltip.joinRecruitNames <- function (_names)
{
	local text = "";
	foreach (name in _names)
	{
		if (text.len() > 0)
		{
			text += ", ";
		}
		text += name;
	}
	return text;
}

::TLW.SituationTooltip.addDynamicRows <- function (_situation, _tooltip)
{
	local ret = this.removeLegendsRows(_tooltip);

	local original = ::new("scripts/entity/world/settlement_modifiers");
	local changed = ::new("scripts/entity/world/settlement_modifiers");
	_situation.onUpdate(changed);
	local keys = [
		"PriceMult", "BuyPriceMult", "SellPriceMult", "FoodPriceMult", "MedicalPriceMult",
		"BuildingPriceMult", "IncensePriceMult", "BeastPartsPriceMult",
		"PovMutagenPriceMult", "PoVCorpsePriceMult",
		"RarityMult", "FoodRarityMult", "MedicalRarityMult", "MineralRarityMult",
		"BuildingRarityMult", "RecruitsMult", "StablesMult"
	];
	local rowID = 80;
	foreach (key in keys)
	{
		local info = this.getModifierInfo(key);
		if (info == null || !(key in original) || !(key in changed))
		{
			continue;
		}

		local line = this.getEffectLine(info.Name, info.Kind, original[key], changed[key]);
		if (line != null)
		{
			ret.push({
				id = rowID++,
				type = "text",
				icon = this.getIconPath(info.Icon),
				text = line
			});
		}
	}

	local recruits = this.getRecruitNames(_situation);
	if (recruits.len() > 0)
	{
		ret.push({
			id = rowID,
			type = "text",
			icon = this.getIconPath("person"),
			text = "Possible Additional Recruits: [color=" + ::Const.UI.Color.povPerkDarkOrange + "]" + this.joinRecruitNames(recruits) + "[/color]"
		});
	}
	return ret;
}
