this.pov_spiked_dog_armor <- this.inherit("scripts/items/armor/armor", {

	m = {},

	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.pov_spiked_dog_armor";
		this.m.Name = "Spiked Dog Armor";
		this.m.Description = "Overlapping iron plates guard the dog's body, while a separate spiked helm protects its head. The added weight slows the dog and tires it sooner.";
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = false;
		this.m.Condition = 100.0;
		this.m.ConditionMax = 100.0;
		this.m.StaminaModifier = -18;
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.updateVariant();
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_pov_spiked_dog_armor";
		this.m.SpriteDamaged = "bust_pov_spiked_dog_armor_damaged";
		this.m.SpriteCorpse = "bust_pov_spiked_dog_armor_dead";
	}

	function onEquip()
	{
		this.armor.onEquip();
		local items = this.getContainer();
		local actor = items.getActor();
		if (actor != null)
		{
			if (items.getItemAtSlot(::Const.ItemSlot.Head) == null)
			{
				items.equip(this.new("scripts/items/helmets/pov_spiked_dog_helmet"));
			}
			::TLW.updateLegendaryDogBattleForged(actor, true);
		}
	}

	function onUnequip()
	{
		local items = this.getContainer();
		local actor = items.getActor();
		local helmet = items.getItemAtSlot(::Const.ItemSlot.Head);
		if (helmet != null && helmet.getID() == "armor.head.pov_spiked_dog_helmet")
		{
			items.unequip(helmet);
		}

		this.armor.onUnequip();
		if (actor != null)
		{
			::TLW.updateLegendaryDogBattleForged(actor, false);
		}
	}

	function onUpdateProperties( _properties )
	{
		local stamina = _properties.Stamina;
		this.armor.onUpdateProperties(_properties);
		// The suit's weight costs 18 Fatigue, but only 12 Initiative.
		_properties.InitiativeFatigueOffset += 12 - (stamina - _properties.Stamina);
	}
});
