this.pov_spiked_dog_helmet <- this.inherit("scripts/items/helmets/helmet", {

	m = {},

	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.pov_spiked_dog_helmet";
		this.m.Name = "Spiked Dog Helm";
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = false;
		this.m.HideHelmetIfDestroyed = false;
		this.m.ReplaceSprite = true;
		this.m.Condition = 60.0;
		this.m.ConditionMax = 60.0;
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
	}

	function onEquip()
	{
		local actor = this.getContainer().getActor();
		if (actor != null)
		{
			local sprite = actor.getType() == ::Const.EntityType.Warhound ? "bust_pov_spiked_warhound_helmet" : "bust_pov_spiked_wardog_helmet";
			this.m.Sprite = sprite;
			this.m.SpriteDamaged = sprite + "_damaged";
			this.m.SpriteCorpse = sprite + "_dead";
			if (!actor.hasSprite("helmet"))
			{
				actor.addSprite("helmet");
			}
			actor.getSprite("helmet").setHorizontalFlipping(!actor.isAlliedWithPlayer());
		}
		this.helmet.onEquip();
	}
});
