::TLW.NamedItemRolls <- {
	function formatRange( _text, _inBar = false )
	{
		return (_inBar ? " " : "\n") + "[color=" + (_inBar ? ::Const.UI.Color.povNamedItemBarRoll : ::Const.UI.Color.povNamedItemRoll) + "][" + _text + "][/color]";
	}

	function prepare( _item, _stat, _bounds, _formula )
	{
		local baseValue = _item.m[_stat];
		_item.m.RollPotential[_stat] <- [_formula(baseValue, _bounds[0]), _formula(baseValue, _bounds[1]), baseValue];
		return function ()
		{
			_item.m[_stat] = _formula(baseValue, ::Math.rand(_bounds[0], _bounds[1]));
		};
	}

	function getText( _item, _stat, _unit = "", _scale = 1, _offset = 0, _onlyChanged = false, _inBar = false )
	{
		if (!::Legends.Mod.ModSettings.getSetting("ShowPotentialOnItems").getValue() || !(_stat in _item.m.RollPotential))
			return "";

		local range = _item.m.RollPotential[_stat];
		if (_onlyChanged && ::Math.abs(_item.m[_stat] - range[2]) < 0.0001)
			return "";

		local first = ::Math.round(range[0] * _scale + _offset);
		local last = ::Math.round(range[1] * _scale + _offset);
		if (first == last) return "";

		return this.formatRange(::Math.min(first, last) + _unit + " to " + ::Math.max(first, last) + _unit, _inBar);
	}
};
