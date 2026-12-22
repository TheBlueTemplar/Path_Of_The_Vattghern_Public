local function addTownHeader(_data, _town)
{
	local rates = ::TLW.CrisisEconomy.getRates();
	if ("Icon" in rates) _data.PovCrisisIcon <- rates.Icon;

	if (_town.isSouthern())
	{
		return _data;
	}

	local owner = _town.getOwner();
	if (owner != null)
	{
		local traits = ::Const.GetFactionNobleTraitsForRelationsScreen(owner);
		_data.PovTownOwner <- {
			Name = owner.getName(),
			Banner = owner.getUIBanner(),
			Traits = typeof traits == "array" ? traits : []
		};
	}
	return _data;
}

::TLW.HooksMod.hook("scripts/entity/world/settlement", function (q)
{
	q.getUIInformation = @(__original) function ()
	{
		return addTownHeader(__original(), this);
	};

	q.getUIPreloadInformation = @(__original) function ()
	{
		return addTownHeader(__original(), this);
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/tooltip/tooltip_events", function(q)
{
	q.onQueryUIElementTooltipData = @(__original) function (_entityId, _elementId, _elementOwner)
	{
		if (_elementId != "pov-crisis-economy")
			return __original(_entityId, _elementId, _elementOwner);

		local rates = ::TLW.CrisisEconomy.getRates();
		if (!("Icon" in rates)) return null;

		local text = rates.Description;
		if (rates == ::TLW.CrisisEconomy.Recovery) text += "\n\nLasts for three days after the crisis ends.";
		text += "\n";
		foreach (row in [
			["Buying prices", rates.Buy, false],
			["Selling prices", rates.Sell, true],
			["Item availability", rates.Stock, true],
			["Town service costs", rates.Services, false],
			["Available recruits", rates.Recruits, true]
		])
		{
			local percent = ::Math.round((row[1] - 1.0) * 100).tointeger();
			local color = (percent > 0) == row[2] ? ::Const.UI.Color.PositiveValue : ::Const.UI.Color.NegativeValue;
			text += "\n• " + format("%s [color=%s]%+d%%[/color]", row[0], color, percent);
		}
		return [
			{ id = 1, type = "title", text = rates.Name },
			{ id = 2, type = "description", text = text }
		];
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/world/camp_screen", function (q)
{
	q.getUIInformation = @(__original) function ()
	{
		local data = __original();
		local banner = ::World.Assets.getBanner();
		if (banner != null && banner != "")
		{
			data.PovCampBanner <- "ui/banners/" + banner + ".png";
		}
		return data;
	};
});
