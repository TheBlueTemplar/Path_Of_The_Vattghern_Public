local refundThreshold = 20;
local purchased = 1;
local refunded = 2;
local granted = 3;

local function refundFlag(_id)
{
	return "PovProfessionRefund_" + _id;
}

local function isFavouredEnemyProfession(_id)
{
	local def = ::Legends.Professions.findById(_id);
	return def != null && def.Const.find("LegendFavouredEnemy") == 0;
}

local function isRefundable(_actor, _id)
{
	local background = _actor.getBackground();
	if (background == null || background.getProfessionBranches().Known.find(::Legends.Professions.Branches.getDef(_id)) != null)
	{
		return false;
	}

	local state = _actor.getFlags().getAsInt(refundFlag(_id));
	// Older saves can have purchased professions without a PoV flag.
	return state == purchased || (state == 0 && _actor.getProfessionPointsSpent() > 0);
}

local function refundProfessionPoint(_skill)
{
	local actor = _skill.getContainer().getActor();
	if (!::MSU.isKindOf(actor, "player") || !actor.hasProfession(_skill.getID()) || !isRefundable(actor, _skill.getID()))
	{
		return;
	}

	if (actor.getLifetimeStats().Tags != null && _skill.getTotalKillStats().HitChance >= refundThreshold)
	{
		actor.getFlags().set(refundFlag(_skill.getID()), refunded);
		actor.setProfessionPoints(actor.getProfessionPoints() + 1);
	}
}

::TLW.HooksMod.hook("scripts/skills/professions/profession_legend_favoured_enemy", function (q)
{
	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		refundProfessionPoint(this);
	};

	q.onCombatFinished = @(__original) function ()
	{
		__original();
		refundProfessionPoint(this);
	};

	q.getDynamicTooltip = @(__original) function (_def, _active)
	{
		local ret = __original(_def, _active);
		local container = this.getContainer();
		local actor = "getActor" in container ? container.getActor() : ::World.State.m.CharacterScreen.getSelectedActor();
		if (!::MSU.isKindOf(actor, "player"))
		{
			return ret;
		}

		local state = actor.getFlags().getAsInt(refundFlag(this.getID()));
		if (state == refunded || !_active || isRefundable(actor, this.getID()))
		{
			ret.push({
				id = 15,
				type = "hint",
				icon = "ui/icons/unlocked_small.png",
				text = state == refunded
					? "The profession point spent here has been refunded."
					: "The profession point spent here is refunded when the favored enemy bonus reaches [color=%positive%]+" + refundThreshold + "[/color]."
			});
		}
		return ret;
	};
});

::TLW.HooksMod.hook("scripts/entity/tactical/player", function (q)
{
	q.unlockProfession = @(__original) function (_id)
	{
		if (!isFavouredEnemyProfession(_id) || this.hasProfession(_id))
		{
			return __original(_id);
		}

		local flags = this.getFlags();
		local key = refundFlag(_id);
		flags.set(key, this.getProfessionPoints() > 0 ? purchased : granted);
		local result = __original(_id);
		if (!result)
		{
			flags.remove(key);
		}
		return result;
	};

	q.resetProfessions = @(__original) function ()
	{
		local flags = this.getFlags();
		local tracked = [];
		foreach (skill in this.getSkills().query(::Const.SkillType.Profession, true))
		{
			local id = skill.getID();
			if (isFavouredEnemyProfession(id) && flags.has(refundFlag(id)))
			{
				tracked.push(id);
			}
		}

		__original();

		local unowedPoints = 0;
		foreach (id in tracked)
		{
			if (!this.hasProfession(id))
			{
				local key = refundFlag(id);
				local state = flags.getAsInt(key);
				if (state == refunded || state == granted)
				{
					++unowedPoints;
				}
				flags.remove(key);
			}
		}

		// Legends also refunds removed professions that did not cost a point or already paid it back.
		this.setProfessionPoints(this.getProfessionPoints() - unowedPoints);
	};
});
