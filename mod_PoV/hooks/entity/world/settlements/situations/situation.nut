::TLW.SituationTooltip <- {};

::TLW.SituationTooltip.getModifierInfo <- function (_key)
{
	local info = null;
	switch (_key)
	{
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

::TLW.SituationTooltip.isOldDynamicLine <- function (_text)
{
	local prefixes = [
		"Buying Prices ", "Selling Prices ", "Available Items for sale ",
		"Available Recruits ", "Available Building Materials ", "Available Minerals ",
		"Available Food ", "Food Items Availability ", "Food Availability ",
		"Food Value ", "Medicine Availability ", "Medicine Value ",
		"Building Materials Value ", "Beast Parts Value ", "Incense Value ",
		"The following backgrounds are added to the recruit pool: ",
		"Additional Possible Recruits ("
	];
	foreach (prefix in prefixes)
	{
		if (_text.find(prefix) == 0)
		{
			return true;
		}
	}
	return false;
}

::TLW.SituationTooltip.removeOldDynamicLines <- function (_tooltip, _hasDynamicRecruitList = false)
{
	if (!_hasDynamicRecruitList)
	{
		foreach (entry in _tooltip)
		{
			if (entry != null && "text" in entry && entry.text != null && entry.text.find("Possible Additional Recruits: ") == 0)
			{
				_hasDynamicRecruitList = true;
				break;
			}
		}
	}
	local ret = [];
	foreach (entry in _tooltip)
	{
		local remove = false;
		if (entry != null && "icon" in entry && entry.icon != null && "text" in entry && "id" in entry)
		{
			if (entry.id == 8 && entry.icon.find("ui/icons/pov_situation_") == 0 && entry.text != null)
			{
				remove = this.isOldDynamicLine(entry.text);
				if (!_hasDynamicRecruitList && (entry.text.find("The following backgrounds are added to the recruit pool: ") == 0 || entry.text.find("Additional Possible Recruits (") == 0))
				{
					remove = false;
				}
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
	if (_base == 0.0 || (_kind == "stock" && _current == 0.0))
	{
		return null;
	}
	local ratio = _kind == "stock" ? _base / _current : _current / _base;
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

::TLW.SituationTooltip.getRecruitNames <- function (_situation)
{
	local draft = [];
	_situation.onUpdateDraftList(draft);
	local names = [];
	foreach (background in draft)
	{
		local name = null;
		if (typeof background == "integer")
		{
			name = ::Legends.Backgrounds.getName(background);
		}
		else if (typeof background == "string")
		{
			name = background;
		}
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
	local recruits = this.getRecruitNames(_situation);
	ret = this.removeOldDynamicLines(ret, recruits.len() > 0);

	local original = ::new("scripts/entity/world/settlement_modifiers");
	local changed = ::new("scripts/entity/world/settlement_modifiers");
	_situation.onUpdate(changed);
	local keys = [
		"BuyPriceMult", "SellPriceMult", "FoodPriceMult", "MedicalPriceMult",
		"BuildingPriceMult", "IncensePriceMult", "BeastPartsPriceMult",
		"RarityMult", "FoodRarityMult", "MedicalRarityMult", "MineralRarityMult",
		"BuildingRarityMult", "RecruitsMult", "StablesMult"
	];
	local rowID = 80;
	foreach (key in keys)
	{
		local info = this.getModifierInfo(key);
		if (info == null || !(key in original) || !(key in changed) || original[key] == 0.0)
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

::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/situation", function (q)
{
	q.getTooltip = @(__original) function ()
	{
		local tooltip = __original();
		if (!::TLW.PovSituation)
		{
			return tooltip;
		}
		return ::TLW.SituationTooltip.addDynamicRows(this, tooltip);
	}
});
