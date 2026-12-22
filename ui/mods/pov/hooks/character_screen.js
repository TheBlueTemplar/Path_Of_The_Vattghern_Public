CharacterScreen.prototype.updatePoVUI = function (_enabled)
{
	$(document.documentElement).toggleClass('pov-ui', _enabled);
	$('img.pov-ui-image').each(function ()
	{
		var image = $(this);
		image.attr('src', image.data(_enabled ? 'povAlternateImage' : 'povOriginalImage'));
	});
};

MainMenuScreen.prototype.updatePoVUI = CharacterScreen.prototype.updatePoVUI;

CharacterScreen.prototype.updatePoVFonts = function (_enabled)
{
	$(document.documentElement).toggleClass('pov-fonts', _enabled);
};

MainMenuScreen.prototype.updatePoVFonts = CharacterScreen.prototype.updatePoVFonts;

mod_PoV.bindPoVUIImage = function (_image, _alternatePath)
{
	if (!_image || !_image.length) return;

	var alternate = Path.GFX + _alternatePath;
	_image.data('povOriginalImage', _image.attr('src')).data('povAlternateImage', alternate).addClass('pov-ui-image');
	if ($(document.documentElement).hasClass('pov-ui')) _image.attr('src', alternate);
};

mod_PoV.bindDifficultyImage = function (_image)
{
	var source = _image.attr('src') || '';
	if (source.indexOf(Path.GFX) === 0)
	{
		var path = source.slice(Path.GFX.length);
		if (/^ui\/(?:images\/difficulty_(?:easy|medium|hard|legend)|icons\/difficulty_(?:easy|medium|hard|legend)(?:_sw)?)\.png$/.test(path))
		{
			var fileStart = path.lastIndexOf('/') + 1;
			mod_PoV.bindPoVUIImage(_image, path.slice(0, fileStart) + 'pov_' + path.slice(fileStart));
			return;
		}
	}

	_image.removeClass('pov-ui-image');
};

mod_PoV.Hooks.createImage = $.fn.createImage;
$.fn.createImage = function (_imagePath)
{
	var image = mod_PoV.Hooks.createImage.apply(this, arguments);
	if (typeof _imagePath === 'string' && _imagePath.indexOf(Path.GFX + 'ui/icons/difficulty_') === 0)
	{
		mod_PoV.bindDifficultyImage(image);
	}
	return image;
};

mod_PoV.Hooks.WorldEventScreen_updateHeader = WorldEventScreen.prototype.updateHeader;
WorldEventScreen.prototype.updateHeader = function ()
{
	var result = mod_PoV.Hooks.WorldEventScreen_updateHeader.apply(this, arguments);
	mod_PoV.bindDifficultyImage(this.mOverlayMiddle.find('img:first'));
	return result;
};

mod_PoV.updateEquipmentPlaceholder = function (_slot)
{
	var item = _slot.data('item');
	if (!item || !item.imageLayer) return;

	var image = item.imageLayer.children('img').first();
	var prefix = Path.GFX + 'ui/items/slots/';
	if (item.isEmpty && item.backgroundImage && item.backgroundImage.indexOf(prefix) === 0)
	{
		var name = item.backgroundImage.slice(prefix.length);
		if (/^inventory_slot_(accessory|ammo|bag|body|helmet|mainhand|offhand|offhand_dw)\.png$/.test(name))
		{
			mod_PoV.bindPoVUIImage(image, 'ui/items/slots/pov_' + name);
			return;
		}
	}

	image.removeClass('pov-ui-image');
};

mod_PoV.Hooks.createPaperdollItem = $.fn.createPaperdollItem;
$.fn.createPaperdollItem = function ()
{
	var slot = mod_PoV.Hooks.createPaperdollItem.apply(this, arguments);
	mod_PoV.updateEquipmentPlaceholder(slot);
	return slot;
};

mod_PoV.Hooks.assignPaperdollItemImage = $.fn.assignPaperdollItemImage;
$.fn.assignPaperdollItemImage = function ()
{
	var result = mod_PoV.Hooks.assignPaperdollItemImage.apply(this, arguments);
	mod_PoV.updateEquipmentPlaceholder(this);
	return result;
};

document.addEventListener('load', function (_event)
{
	var image = _event.target;
	if (image.tagName !== 'IMG' || image.getAttribute('src') !== Path.GFX + 'ui/buttons/icon_time.png') return;

	var icon = $(image);
	if (!icon.hasClass('pov-ui-image'))
	{
		mod_PoV.bindPoVUIImage(icon, 'ui/buttons/pov_icon_time.png');
	}
}, true);

mod_PoV.Hooks.DayTimeModule_createDIV = WorldScreenTopbarDayTimeModule.prototype.createDIV;
WorldScreenTopbarDayTimeModule.prototype.createDIV = function (_parentDiv)
{
	mod_PoV.Hooks.DayTimeModule_createDIV.call(this, _parentDiv);
	mod_PoV.bindPoVUIImage(this.mDayTimeImage, 'ui/images/pov_day_time.png');
};

mod_PoV.Hooks.WorldObituaryScreen_createDIV = WorldObituaryScreen.prototype.createDIV;
WorldObituaryScreen.prototype.createDIV = function (_parentDiv)
{
	mod_PoV.Hooks.WorldObituaryScreen_createDIV.call(this, _parentDiv);
	if (this.mColumnTime)
	{
		mod_PoV.bindPoVUIImage(this.mColumnTime.find('img.header-icon'), 'ui/images/pov_day_time.png');
	}
};

mod_PoV.Hooks.WorldObituaryScreen_addListEntry = WorldObituaryScreen.prototype.addListEntry;
WorldObituaryScreen.prototype.addListEntry = function (_data)
{
	if (typeof _data.KilledBy === 'string')
	{
		var fate = _data.KilledBy.replace(/\[color\s*=\s*(#[0-9a-f]{6})\s*\]([^\[]*)\[\/color\]/gi, function (_match, _color, _name)
		{
			return XBBCODE.process({ text: '[color=' + _color + ']' + _name + '[/color]', removeMisalignedTags: false, addInLineBreaks: false }).html;
		});

		if (fate !== _data.KilledBy)
		{
			_data = $.extend({}, _data, { KilledBy: fate });
		}
	}

	return mod_PoV.Hooks.WorldObituaryScreen_addListEntry.call(this, _data);
};

mod_PoV.Hooks.ProfessionModule_createDIV = CharacterScreenProfessionModule.prototype.createDIV;
CharacterScreenProfessionModule.prototype.createDIV = function (_parentDiv)
{
	mod_PoV.Hooks.ProfessionModule_createDIV.call(this, _parentDiv);
	mod_PoV.bindPoVUIImage(this.mCampPanelFrame, 'ui/skin/pov_inventory_profession_camp_panel.png');
};

mod_PoV.Hooks.createInput = $.fn.createInput;
$.fn.createInput = function (_text, _minLength, _maxLength, _tabIndex, _inputUpdatedCallback, _classes, _acceptCallback, _inputId)
{
	var input = mod_PoV.Hooks.createInput.apply(this, arguments);
	var inputId = Number(_inputId);
	if (inputId === 2 || inputId === 3 || inputId === 4 || inputId === 5)
	{
		input.addClass('pov-input-' + inputId);
	}
	return input;
};
