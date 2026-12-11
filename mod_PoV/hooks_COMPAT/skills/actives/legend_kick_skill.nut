::TLW.HooksMod.hook("scripts/skills/actives/legend_kick_skill", function ( q ) {

	q.getTooltip = @(__original) function ()
	{
		local ret = __original();
		if (::Legends.Perks.has(this, ::Legends.Perk.LegendPugilist))
		{
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/armor_damage.png",
				text = "Deals damage with [color=%positive%]80%[/color] effectiveness against armor"
			});
		}
		return ret;
	};

	q.onAnySkillUsed = @(__original) function( _skill, _targetEntity, _properties )
	{	
		if (_skill == this)
		{
			// Overwriting Legends
			_properties.MeleeSkill += 25;
			_properties.DamageRegularMin = 0;
			_properties.DamageRegularMax = 0;
			_properties.DamageArmorMult = 0.0;

			if (_properties.IsSpecializedInFists)
			{
				_properties.MeleeSkill += 15;
				this.m.HitChanceBonus += 15;
			}

			if (::Legends.Perks.has(this, ::Legends.Perk.LegendPugilist))
			{
				local actor = this.getContainer().getActor();
				local armor = actor.getArmor(this.Const.BodyPart.Body);
				local armorBonus = armor >= 50 ? this.Math.min(50, this.Math.floor(armor * 0.1)) : 0;
				_properties.DamageRegularMin = 5 + armorBonus;
				_properties.DamageRegularMax = 10 + armorBonus;
				_properties.DamageArmorMult = 0.80;
			}
		}
	}

});	
