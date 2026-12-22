::TLW.HooksMod.hook("scripts/skills/perks/perk_legend_ambidextrous", function ( q ) {

	q.hasEmptyHandsForBlock <- function ()
	{
		local actor = this.getContainer().getActor();
		local items = actor.getItems();
		return items.getItemAtSlot(::Const.ItemSlot.Mainhand) == null
			&& items.getItemAtSlot(::Const.ItemSlot.Offhand) == null
			&& actor.isOffhandFree();
	};

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		if (this.hasEmptyHandsForBlock())
		{
			_properties.Block += 5;
		}
	}

	q.getActorHoverTooltip = @(__original) function (_activeEntity, _stacks = 1)
	{
		local result = __original(_activeEntity, _stacks);
		if (this.hasEmptyHandsForBlock())
		{
			result += ", [color=%positive%]+5[/color] " + ::Legends.Text.inlineIcons("block");
		}
		return result;
	}

	q.getPovBucklerBash <- function ()
	{
		if (::TLW.hasFOTN)
		{
			return null;
		}

		local actor = this.getContainer().getActor();
		local bash = ::Legends.Actives.get(this, ::Legends.Active.LegendBucklerBash);
		return bash != null && ::Legends.Weapons.isOffHandSkill(actor, bash) ? bash : null;
	};

	q.isHidden = @(__original) function ()
	{
		return __original() && this.getPovBucklerBash() == null;
	};

	q.getTooltip = @(__original) function ()
	{
		if (this.getPovBucklerBash() == null)
		{
			local result = __original();
			if (this.hasEmptyHandsForBlock())
			{
				result.push({
					id = 6,
					type = "text",
					icon = "ui/icons/block.png",
					text = "[color=%positive%]+5[/color] Block"
				});
			}
			return result;
		}

		return [
			{ id = 1, type = "title", text = "Fluid" },
			{ id = 2, type = "description", text = "Follows up eligible attacks with a free Buckler Bash if the target is still adjacent." }
		];
	};

	q.onAnySkillExecuted = @(__original) function( _skill, _targetTile, _targetEntity, _forFree )
	{
		// using this with ambi caused a crash --> simple fix
		if (_skill.getID() == "actives.pov_charge")
		{
			return;
		}

		local bash = this.getPovBucklerBash();
		if (bash != null)
		{
			local actor = this.getContainer().getActor();
			if (_forFree || !_skill.isAttack() || _skill == bash || ::Legends.Weapons.isOffHandSkill(actor, _skill) || ::Legends.S.isEntityNullOrDead(actor, _targetEntity))
			{
				return;
			}

			::Legends.S.delayEvaluationForFollowUp(actor, bash);
			::Time.scheduleEvent(::TimeUnit.Virtual, ::Const.Combat.RiposteDelay, function (_perk)
			{
				if (::Legends.S.isEntityNullOrDead(actor, _targetEntity) || !actor.isPlacedOnMap() || !_targetEntity.isPlacedOnMap())
				{
					return;
				}

				local currentBash = _perk.getPovBucklerBash();
				if (currentBash != bash || actor.getTile().getDistanceTo(_targetEntity.getTile()) > bash.getMaxRange())
				{
					return;
				}

				_perk.executeFollowUpAttack({ TargetTile = _targetEntity.getTile(), Skill = bash });
			}, this);
			return;
		}

		__original(_skill, _targetTile, _targetEntity, _forFree);
	}
});
