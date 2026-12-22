this.pov_named_steel_buckler_shield <- this.inherit("scripts/items/shields/named/named_shield", {
	m = {
		PrimaryOffhandAttack = null
		},
	function create()
	{
		this.named_shield.create();
		this.m.ID = "shield.pov_named_steel_buckler";
		//this.m.Name = "Steel Buckler";
		this.m.NameList = this.Const.Strings.ShieldNames;
		this.m.Description = "A steel buckler of superior quality, obviously the result of an excellent craftsman. Decorated with ornate details. Despite its looks, its central metal tip is further reinforced, allowing for more powerful bashes.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.Variants = [
			1,
			2,
			3
		];
		this.m.Variant = this.m.Variants[this.Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.Value = 1250;
		this.m.Block = 7;
		this.m.MeleeDefense = 10;
		this.m.RangedDefense = 10;
		this.m.StaminaModifier = -7;
		this.m.Condition = 50;
		this.m.ConditionMax = 50;
		this.randomizeValues();
	}

	function onSerialize(_out)
	{
		this.getFlags().set("PovSteelBucklerBlockAdjusted", true);
		this.named_shield.onSerialize(_out);
	}

	function onDeserialize(_in)
	{
		this.named_shield.onDeserialize(_in);
		if (!this.getFlags().has("PovSteelBucklerBlockAdjusted"))
		{
			// Older saves store the named roll against a base of 10.
			this.m.Block = ::Math.round(this.m.Block * 0.7);
		}
	}

	function getTooltip()
	{
		local result = this.named_shield.getTooltip();
		result.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = "In battle, gain Melee Defense and Block equal to 7% of current Initiative, plus half that bonus as Ranged Defense."
		});
		return result;
	}

	function updateVariant()
	{
		this.m.Sprite = "pov_named_steel_buckler_shield_0" + this.m.Variant;
		this.m.SpriteDamaged = "pov_named_steel_buckler_shield_0" + this.m.Variant + "_damaged";
		this.m.ShieldDecal = "pov_named_steel_buckler_shield_0" + this.m.Variant + "_destroyed";
		this.m.IconLarge = "shields/pov_inventory_named_steel_buckler_shield_0" + this.m.Variant + ".png";
		this.m.Icon = "shields/pov_icon_named_steel_buckler_shield_0" + this.m.Variant + ".png";
	}

	function onEquip()
	{
		this.named_shield.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.KnockBack);
		::Legends.Actives.grant(this, ::Legends.Active.LegendBucklerBash, function (_skill) {
			_skill.m.Icon = "skills/pov_active_steel_buckler_bash.png";
			_skill.m.IconDisabled = "skills/pov_active_steel_buckler_bash_sw.png";
			_skill.m.Overlay = "pov_active_steel_buckler_bash";
			this.m.PrimaryOffhandAttack = ::MSU.asWeakTableRef(_skill);
		}.bindenv(this));

		::Legends.Effects.grant(this, ::Legends.Effect.LegendBucklerDefense, function(_effect) {
			_effect.m.Bonus = 7;
			_effect.setItem(this);
			this.m.SkillPtrs.push(_effect);
		}.bindenv(this));
	}

	function onUnequip ()
	{
		named_shield.onUnequip();
		m.PrimaryOffhandAttack = null;
	}

	function getPrimaryOffhandAttack ()
	{
		return m.PrimaryOffhandAttack;
	}

});

