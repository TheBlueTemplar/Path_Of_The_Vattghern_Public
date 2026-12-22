::TLW.Reading <- {
	BaseLimit = 2,

	getLiteracyError = function (_actor)
	{
		if (_actor.isStabled() || _actor.getBackground() == null)
		{
			return "This character cannot read books or scrolls.";
		}

		local skills = _actor.getSkills();
		local background = _actor.getBackground().getID();
		if (skills.hasTrait(::Legends.Trait.Dumb) || skills.hasSkill("injury.brain_damage")
			|| background == "background.wildman" || background == "background.legend_berserker"
			|| background == "background.legend_commander_berserker")
		{
			return "It is impossible for this character to read, and hopeless to try teaching them!";
		}

		local flags = _actor.getFlags();
		if (!flags.has("PovCanRead") || flags.has("PovCannotRead"))
		{
			return "Failed to use this item as the user [color=" + ::Const.UI.Color.NegativeValue + "]cannot read![/color]";
		}
		return null;
	},

	getLimit = function (_actor)
	{
		local skills = _actor.getSkills();
		local limit = this.BaseLimit;
		if (_actor.getFlags().has("PovReadLimitEducated")) ++limit;
		if (skills.hasPerk(::Legends.Perk.Student)) ++limit;
		if (skills.hasTrait(::Legends.Trait.Bright)) ++limit;
		if (::Legends.Professions.has(_actor, ::Legends.Profession.LegendScholar)) limit += 92;
		return limit;
	},

	getReadCount = function (_actor)
	{
		local flags = _actor.getFlags();
		// PoV's book counter already includes Ancient Scrolls read under PoV.
		return flags.getAsInt("PovSkillBookCount") + flags.getAsInt("PovTrainingScrollCount")
			+ flags.getAsInt("LegendsSkillBookCount") + flags.getAsInt("LegendsScrollCount");
	},

	getUseError = function (_actor)
	{
		local literacyError = this.getLiteracyError(_actor);
		if (literacyError != null) return literacyError;

		local limit = this.getLimit(_actor);
		if (this.getReadCount(_actor) >= limit)
			return "This character has reached their lifetime limit of " + limit + " books and scrolls.";

		local injury = ::Legends.Effects.get(_actor, ::Legends.Effect.LegendHeadache);
		if (injury != null)
			return "This character is recovering from a reading headache for another [color=%negative%]" + injury.m.HealingTimeMin + "-" + injury.m.HealingTimeMax + "[/color] days.";

		local effect = ::Legends.Effects.get(_actor, ::Legends.Effect.LegendIrritable);
		if (effect != null)
			return "This character is recovering from reading burnout for another [color=%negative%]" + effect.m.HealingTime + "[/color] days.";

		if (_actor.getSkills().hasSkillOfType(::Const.SkillType.TemporaryInjury))
			return "This character cannot read books or scrolls while recovering from an injury.";

		return null;
	},

	applyBurnout = function (_actor, _baseCooldown)
	{
		local cooldown = _baseCooldown;
		local skills = _actor.getSkills();
		if (skills.hasPerk(::Legends.Perk.Student) || skills.hasTrait(::Legends.Trait.Bright))
			cooldown = ::Math.min(cooldown, 30);
		if (::Legends.Professions.has(_actor, ::Legends.Profession.LegendScholar))
			cooldown = ::Math.min(cooldown, 15);

		::Legends.Effects.grant(_actor, ::Legends.Effect.LegendHeadache, function (_effect) {
			_effect.m.IrritableHealingTime = cooldown;
		});
	},

	getCooldownText = function (_baseCooldown)
	{
		return "Base reading burnout lasts [color=%negative%]" + _baseCooldown + "[/color] days. Student and Bright cap it at 30 days, and Scholar caps it at 15.";
	},

	addTooltip = function (_tooltip)
	{
		_tooltip.push({
			id = 68,
			type = "text",
			icon = "ui/icons/warning.png",
			text = "Requires literacy. Books and Scrolls share a base lifetime limit of [color=%negative%]" + this.BaseLimit + "[/color]. Education, Student, Bright and Scholar increase the limit."
		});
	}
};

::TLW.HooksMod.hook("scripts/items/misc/legend_skill_book", function (q) {
	
	// This hook heavily overwrites and reworks the Legends Skill Books!

	q.create = @(__original) function ()
	{
		__original();
		this.m.IsPrecious = true;
		this.m.Cooldown = 40; // also need to hook children, just to be sure
		this.m.HasToBeIdentified = false; // safety net in case they change it
		this.m.Value = 3000; // just for reference
	}	

	q.getTooltip = @(__original) function ()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = getName()
			},
			{
				id = 2,
				type = "description",
				text = getDescription()
			},
			{
				id = 66,
				type = "text",
				text = getValueString()
			},
			{
				id = 3,
				type = "image",
				image = getIcon()
			},
			{
				id = 65,
				type = "text",
				text = "Right-click to use on a character. Intensely studying will lead to [color=" + ::Const.UI.Color.NegativeValue + "]burnout[/color]. What kind of mercenary wants to study?"
			},
			{
				id = 67,
				type = "text",
				text = ::TLW.Reading.getCooldownText(this.m.Cooldown)
			}
		];

		local selection = this.m.PerkGroupSelection;
			result.push({
				id = 10,
				type = "text",
				icon = "ui/icons/scroll_01.png",
				text = "Reading this will allow the user to learn [color=%negative%]" + selection + "[/color] perk group. Following perks will be added if not already in the tree:"
			});

			local tree = ::MSU.deepClone(this.m.PerkGroups.filter(function (_, _it) { return _it.Name == this.m.PerkGroupSelection; }.bindenv(this)).top().Tree);
			foreach (perk in tree.reduce(function (a, b) { a.extend(b); return a; }).map(@(_def) ::Const.Perks.PerkDefObjects[_def])) {
				result.push({
					id = 10,
					type = "text",
					text = "[leg_img](gfx/" + perk.Icon + ",height=20px,width=20px)[/leg_img] [color=%perk%]" + perk.Name + "[/color]"
				});
			}

		::TLW.Reading.addTooltip(result);

		//optional?
		/*local actor = ::World.State.m.CharacterScreen.getSelectedActor();
		if (::World.State.isInCharacterScreen() && actor != null) {
			local injury = ::Legends.Effects.get(actor, ::Legends.Effect.LegendHeadache);
			if (injury != null) {
				result.push({
					id = 10,
					type = "text",
					icon = "ui/icons/cancel.png",
					text = "Cannot be used for next [color=%negative%]" + injury.m.HealingTimeMin + "-" + injury.m.HealingTimeMax + "[/color] days because of [color=%status%]" + injury.getName() + "[/color] status"
				});
				return result;
			}
			local effect = ::Legends.Effects.get(actor, ::Legends.Effect.LegendIrritable);
			if (effect != null) {
				result.push({
					id = 10,
					type = "text",
					icon = "ui/icons/cancel.png",
					text = "Cannot be used for next [color=%negative%]" + effect.m.HealingTime + "[/color] days because of [color=%status%]" + effect.getName() + "[/color] status"
				});
				return result;
			}
		}*/

		return result;
	}

	q.getName = @(__original) function ()
	{
		return this.m.BookName + " " + this.m.PerkGroupSelection;
	}

	q.isAbleToUseScroll = @(__original) function (_actor)
	{
		local error = ::TLW.Reading.getUseError(_actor);
		return error == null ? true : error;
	}

	q.onUse = @(__original) function (_actor,_item = null)
	{
		local result = this.isAbleToUseScroll(_actor);
		if (typeof result == "string")
		{
			::Sound.play("sounds/scribble.wav", ::Const.Sound.Volume.Inventory);
			::World.State.m.CharacterScreen.m.JSHandle.asyncCall("openPopupDialog", ::Legends.tooltip(result));
			return false;
		}

		local tree = null;
		foreach (perkGroup in this.m.PerkGroups)
		{
			if (perkGroup.Name == this.m.PerkGroupSelection)
			{
				tree = perkGroup;
			}
		}

		if (_actor.getBackground().hasPerkGroup(tree)) {
			::Sound.play("sounds/scribble.wav", ::Const.Sound.Volume.Inventory);
			::World.State.m.CharacterScreen.m.JSHandle.asyncCall("openPopupDialog", ::Legends.tooltip("[color=%negative%]The character already knows what is in this book, and cannot benefit from reading it.[/color]"));
			return false;
		}

		_actor.getBackground().addPerkGroup(tree.Tree);

		::World.State.m.CharacterScreen.m.JSHandle.asyncCall("openPopupDialog", ::Legends.tooltip("The [color=%negative%]%group%[/color] perk group has been added to this character.", [["group", this.m.PerkGroupSelection]]));
		::Sound.play("sounds/scribble.wav", ::Const.Sound.Volume.Inventory);

		_actor.getFlags().increment("PovSkillBookCount");
		if (this.getID() == "misc.legend_ancient_scroll")
		{
			_actor.getFlags().increment("PovAncientScrollCount");
		}
		::TLW.Reading.applyBurnout(_actor, this.m.Cooldown);

		::Sound.play("sounds/scribble.wav", ::Const.Sound.Volume.Inventory);
		return true;
	}
});

