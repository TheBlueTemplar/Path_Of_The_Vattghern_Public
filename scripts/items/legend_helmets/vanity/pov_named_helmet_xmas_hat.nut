this.pov_named_helmet_xmas_hat <- this.inherit("scripts/items/legend_helmets/vanity/pov_helmet_xmas_hat", {
	m = {
		RollPotential = null
	},

	function create()
	{
		this.pov_helmet_xmas_hat.create();
		this.m.ID = "armor.head.pov_named_helmet_xmas_hat";
		this.m.ItemType = this.m.ItemType | ::Const.Items.ItemType.Named;
		this.m.IsPrecious = true;
		this.m.Name = ::MSU.Array.rand(::Const.Strings.PovNamedXmasHatNames);
		this.m.Description = "A sumptuous Yule hat of golden velvet and pale fur, the sort a northern lord might wear to his winter feast. Its thick quilted lining takes the sting out of a glancing blow. The tailor swore a lucky stitch was hidden in the hem.";
		this.m.ArmorDescription = this.m.Description;
		this.m.Value = 880;
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.m.RollPotential = {};

		local rolls = ::TLW.NamedItemRolls;
		rolls.prepare(this, "ConditionMax", [10, 20], @(_base, _roll) _roll)();
		rolls.prepare(this, "ResolveBonus", [2, 4], @(_base, _roll) _roll)();
		rolls.prepare(this, "LuckBonus", [1, 3], @(_base, _roll) _roll)();
		this.m.Condition = this.m.ConditionMax;
	}

	function getTooltip()
	{
		local result = this.pov_helmet_xmas_hat.getTooltip();
		this.appendArmorRoll(result, 0);
		return result;
	}

	function getArmorTooltip( _result, _isExtraVanity )
	{
		local start = _result.len();
		this.legend_helmet_upgrade.getArmorTooltip(_result, _isExtraVanity);
		this.appendArmorRoll(_result, start);
	}

	function appendArmorRoll( _result, _start )
	{
		for (local i = _start; i < _result.len(); ++i)
		{
			local row = _result[i];
			if ("icon" in row && row.icon == "ui/icons/armor_head.png" && "text" in row)
			{
				row.text += ::TLW.NamedItemRolls.getText(this, "ConditionMax", "", 1, 0, false, row.type == "progressbar");
				return;
			}
		}
	}

	function onArmorTooltip( _result )
	{
		local start = _result.len();
		this.pov_helmet_xmas_hat.onArmorTooltip(_result);
		_result[start].text += ::TLW.NamedItemRolls.getText(this, "ResolveBonus");
		_result[start + 1].text += ::TLW.NamedItemRolls.getText(this, "LuckBonus", "%");
		return _result;
	}

	function updateVariant()
	{
		this.m.Sprite = "pov_xmas_hat_named";
		this.m.SpriteDamaged = "pov_xmas_hat_named_damaged";
		this.m.SpriteCorpse = "pov_xmas_hat_named_dead";
		this.m.Icon = "legend_helmets/vanity/pov_inventory_named_xmas_hat.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = this.m.Icon;
		this.m.OverlayIconLarge = this.m.OverlayIcon;
	}

	function onSerialize( _out )
	{
		_out.writeString(this.m.Name);
		_out.writeU8(this.m.ConditionMax);
		_out.writeU8(this.m.ResolveBonus);
		_out.writeU8(this.m.LuckBonus);
		this.legend_helmet_upgrade.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.m.Name = _in.readString();
		this.m.ConditionMax = _in.readU8();
		this.m.ResolveBonus = _in.readU8();
		this.m.LuckBonus = _in.readU8();
		this.legend_helmet_upgrade.onDeserialize(_in);
	}
});
