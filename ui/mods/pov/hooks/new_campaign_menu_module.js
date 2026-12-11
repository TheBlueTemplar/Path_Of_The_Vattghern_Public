mod_PoV.Hooks.NewCampaignMenuModule_createDIV = NewCampaignMenuModule.prototype.createDIV;
NewCampaignMenuModule.prototype.createDIV = function (_parentDiv)
{
	mod_PoV.Hooks.NewCampaignMenuModule_createDIV.call(this, _parentDiv);
	this.mDifficultyLegendaryLabel.html('Death March');
	this.mEconomicDifficultyLegendaryLabel.html('Depression');

	// Rename "Starting Funds"
	this.mContainer.find('.title-font-big').each(function()
	{
		var title = $(this).text().trim();
		if (title === 'Starting Funds')
		{
			$(this).html('Starting Resources'); // <-- your new name here
		}
		else if (title === 'Company Origin')
		{
			var fontSize = parseFloat($(this).css('font-size'));
			if (!isNaN(fontSize))
			{
				$(this).css('font-size', (fontSize + 3) + 'px');
			}
		}
	});
}

mod_PoV.Hooks.NewCampaignMenuModule_addScenarioHeader = NewCampaignMenuModule.prototype.addScenarioHeader;
NewCampaignMenuModule.prototype.addScenarioHeader = function (_group, _row, _submodGroups)
{
	if (_submodGroups && _group >= 5 && _submodGroups[_group - 5] === 'PoV')
	{
		var header = $('<div class="title title-font-big font-color-title">PoV: <img src="' + Path.GFX + 'ui/traits/pov_vattghern.png" style="width: 48px; height: 48px; vertical-align: middle;"/></div>');
		_row.append(header);
		return;
	}
	mod_PoV.Hooks.NewCampaignMenuModule_addScenarioHeader.call(this, _group, _row, _submodGroups);
	if (_group >= 0 && _group <= 2)
	{
		mod_PoV.bindDifficultyImage(_row.children('.title').last().find('img:first'));
	}
};

mod_PoV.Hooks.NewCampaignMenuModule_updateStartingScenarioDescription = NewCampaignMenuModule.prototype.updateStartingScenarioDescription;
NewCampaignMenuModule.prototype.updateStartingScenarioDescription = function ()
{
	var result = mod_PoV.Hooks.NewCampaignMenuModule_updateStartingScenarioDescription.apply(this, arguments);
	mod_PoV.bindDifficultyImage(this.mScenariosDifficulty);
	return result;
};

mod_PoV.Hooks.ModSettingsScreen_addModPanelButtonToList = ModSettingsScreen.prototype.addModPanelButtonToList;
ModSettingsScreen.prototype.addModPanelButtonToList = function (_panel)
{
	mod_PoV.Hooks.ModSettingsScreen_addModPanelButtonToList.call(this, _panel);
	if (_panel.id === 'mod_PoV' && _panel.button)
	{
		var icon = $('<img src="' + Path.GFX + 'ui/traits/pov_vattghern.png"/>');
		icon.css({ width: '24px', height: '24px', 'vertical-align': 'middle', 'margin-left': '0.4rem' });
		_panel.button.append(icon);
	}
};

/*var povCreateDIV = NewCampaignMenuModule.prototype.createDIV; // Note: the var must be unique as the var itself is a global var, you don't want to overwrite something from other mods
NewCampaignMenuModule.prototype.createDIV = function (_parentDiv)
{
povCreateDIV.call(this, _parentDiv); // to call the original
this.mDifficultyLegendaryLabel.html('Your new name')
}*/
