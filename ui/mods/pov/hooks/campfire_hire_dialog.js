mod_PoV.Hooks.CampfireHireDialog_updateDetailsPanel = WorldCampfireScreenHireDialogModule.prototype.updateDetailsPanel;
mod_PoV.Hooks.CampfireHireDialog_notifyBackendHireRosterEntry = WorldCampfireScreenHireDialogModule.prototype.notifyBackendHireRosterEntry;
mod_PoV.Hooks.CampfireHireDialog_hide = WorldCampfireScreenHireDialogModule.prototype.hide;

WorldCampfireScreenHireDialogModule.prototype.updateDetailsPanel = function (_element)
{
	mod_PoV.Hooks.CampfireHireDialog_updateDetailsPanel.call(this, _element);

	if (_element && _element.length && _element.data('entry').PoVPurchaseLimitReached)
	{
		this.mDetailsPanel.HireButton.enableButton(true);
	}
};

WorldCampfireScreenHireDialogModule.prototype.notifyBackendHireRosterEntry = function (_entryID, _callback)
{
	var self = this;
	return mod_PoV.Hooks.CampfireHireDialog_notifyBackendHireRosterEntry.call(this, _entryID, function (_result)
	{
		if (_result && _result.PoVPurchaseLimitMessage)
		{
			self.showPoVPurchaseLimitNotice(_result.PoVPurchaseLimitMessage);
			return;
		}

		_callback(_result);
	});
};

WorldCampfireScreenHireDialogModule.prototype.showPoVPurchaseLimitNotice = function (_message)
{
	if (this.mPoVPurchaseLimitNotice)
	{
		return;
	}

	var self = this;
	var popup = this.mContainer.createPopupDialog('Upgrade Limit Reached', null, null, 'pov-camp-upgrade-limit');
	this.mPoVPurchaseLimitNotice = popup;
	popup.addPopupDialogOkButton(function ()
	{
		self.closePoVPurchaseLimitNotice();
	});
	popup.addPopupDialogContent($('<div class="pov-camp-upgrade-limit-message text-font-normal font-color-label"/>').text(_message));
};

WorldCampfireScreenHireDialogModule.prototype.closePoVPurchaseLimitNotice = function ()
{
	if (this.mPoVPurchaseLimitNotice)
	{
		this.mPoVPurchaseLimitNotice.destroyPopupDialog();
		this.mPoVPurchaseLimitNotice = null;
	}
};

WorldCampfireScreenHireDialogModule.prototype.hide = function ()
{
	this.closePoVPurchaseLimitNotice();
	return mod_PoV.Hooks.CampfireHireDialog_hide.call(this);
};
