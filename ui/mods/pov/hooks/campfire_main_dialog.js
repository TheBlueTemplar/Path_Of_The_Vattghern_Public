mod_PoV.Hooks.CampfireMainDialog_createSlot = WorldCampfireScreenMainDialogModule.prototype.createSlot;

WorldCampfireScreenMainDialogModule.prototype.createSlot = function (_data, _index, _content)
{
	mod_PoV.Hooks.CampfireMainDialog_createSlot.call(this, _data, _index, _content);

	if (_data == null || !_data.PoVOpenUpgradeList)
	{
		return;
	}

	var self = this;
	_content.children('.slot' + _index).not('.no-pointer-events').css('cursor', 'pointer').on('click', function ()
	{
		self.mParent.notifyBackendSlotClicked(_index);
	});
};
