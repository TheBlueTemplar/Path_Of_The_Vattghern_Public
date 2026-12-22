mod_PoV.Hooks.TownMain_loadFromData = WorldTownScreenMainDialogModule.prototype.loadFromData;
WorldTownScreenMainDialogModule.prototype.loadFromData = function (_data)
{
	mod_PoV.Hooks.TownMain_loadFromData.call(this, _data);

	this.mContainer.children('.pov-town-owner-banner').remove();
	var header = this.mDialogContainer.findDialogHeaderContainer();
	var previousCrisis = header.children('.pov-town-crisis');
	previousCrisis.unbindTooltip();
	previousCrisis.remove();
	if (_data.PovCrisisIcon)
	{
		var crisis = $('<div class="pov-town-crisis" role="img" aria-label="Settlement economy"/>');
		crisis.css('background-image', 'url("' + Path.GFX + _data.PovCrisisIcon + '")');
		crisis.bindTooltip({ contentType: 'ui-element', elementId: 'pov-crisis-economy' });
		header.append(crisis);
	}

	var previousOwner = header.children('.pov-town-owner');
	previousOwner.find('.pov-town-owner-trait').unbindTooltip();
	previousOwner.remove();

	var owner = _data.PovTownOwner;
	if (!owner) return;

	if (owner.Banner)
	{
		this.mContainer.append($('<img class="pov-town-owner-banner" alt=""/>').attr('src', Path.GFX + owner.Banner));
	}

	var details = $('<div class="pov-town-owner text-font-normal font-bottom-shadow"/>');
	details.append($('<div class="pov-town-owner-name font-bold font-color-title"/>').text('Owner: ' + owner.Name));

	for (var i = 0; i < Math.min(2, owner.Traits.length); ++i)
	{
		var trait = owner.Traits[i];
		var label = $('<div class="pov-town-owner-trait"/>').text('• ' + trait.Name);
		if (trait.Color)
		{
			label.css('color', trait.Color.replace(/#135213/gi, '#1e861e').replace(/#8f1e1e/gi, '#a22424').replace(/#000ec1/gi, '#2176c5'));
		}
		label.bindTooltip({ contentType: 'ui-element', elementId: 'faction-trait-tooltip', entityId: trait.ID });
		details.append(label);
	}

	header.append(details);
};

mod_PoV.Hooks.CampMain_loadFromData = CampScreenMainDialogModule.prototype.loadFromData;
CampScreenMainDialogModule.prototype.loadFromData = function (_data)
{
	mod_PoV.Hooks.CampMain_loadFromData.call(this, _data);

	this.mContainer.children('.pov-camp-company-banner').remove();
	if (_data.PovCampBanner)
	{
		this.mContainer.append($('<img class="pov-camp-company-banner" alt=""/>').attr('src', Path.GFX + _data.PovCampBanner));
	}
};
