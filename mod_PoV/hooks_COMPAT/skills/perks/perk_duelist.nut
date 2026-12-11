::TLW.HooksMod.hook("scripts/skills/perks/perk_duelist", function (q)
{
	q.m.AllowedWeapons.extend([
		"shield.pov_steel_buckler",
		"shield.pov_named_steel_buckler"
	]);

	q.hasPovDuelistShield <- function (_actor)
	{
		local items = _actor.getItems();
		local main = items.getItemAtSlot(::Const.ItemSlot.Mainhand);
		local off = items.getItemAtSlot(::Const.ItemSlot.Offhand);
		return this.isValid(main, off) && this.isValidOffhand(main, off);
	};

	q.getBonus = @() function (_actor = null)
	{
		local actor = _actor != null ? _actor : this.getContainer().getActor();
		return this.hasPovDuelistShield(actor) ? ::TLW.getGripArmorPenetration(actor.getCurrentProperties().MeleeSkill) * 0.5 : 0.0;
	};

	q.onAnySkillUsed = @(__original) function (_skill, _targetEntity, _properties)
	{
		__original(_skill, _targetEntity, _properties);
		if (_skill.isAttack() && !_skill.isRanged() && this.hasPovDuelistShield(this.getContainer().getActor()))
		{
			_properties.MeleeDamageMult *= 1.125;
		}
	};

	q.getDynamicTooltip = @() function (_actor = null)
	{
		local actor = _actor != null ? _actor : this.getContainer().getActor();
		if (!this.hasPovDuelistShield(actor))
		{
			return [{
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "Equip an eligible buckler or light shield to activate Duelist's passive."
			}];
		}

		local bonus = this.getBonus(actor);
		return [{
			id = 6,
			type = "text",
			icon = "ui/icons/direct_damage.png",
			text = format("[color=%%positive%%]+%.2f%%[/color] armor penetration", bonus * 100.0) + (bonus >= 0.10 ? " (cap reached)" : "")
		}];
	};
});

::TLW.HooksMod.hook("scripts/items/weapons/weapon", function (q)
{
	q.getShieldDamage = @(__original) function ()
	{
		local damage = __original();
		local container = this.getContainer();
		if (container == null || container.getActor() == null)
		{
			return damage;
		}

		local actor = container.getActor();
		local duelist = ::Legends.Perks.get(this, ::Legends.Perk.Duelist);
		if (duelist != null && !this.isItemType(::Const.Items.ItemType.RangedWeapon) && duelist.hasPovDuelistShield(actor))
		{
			return ::Math.floor(damage * 1.125);
		}
		return damage;
	};
});
