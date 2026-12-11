::TLW.HooksMod.hook("scripts/skills/backgrounds/historian_background", function(q)
{
	q.create = @(__original) function()
	{
		__original();
		if (this.m.PerkTreeDynamic != null)
		{
			this.m.PerkTreeDynamic = clone this.m.PerkTreeDynamic;
			this.m.PerkTreeDynamic.Class = clone this.m.PerkTreeDynamic.Class;
		}
		this.m.PerkTreeDynamic.Class.extend([
			::Const.Perks.InventorClassTree,
		]);
	}
	
	q.onAdded = @(__original) function()
	{
		__original();
		local actor = this.getContainer().getActor();

		if (!actor.getFlags().has("PovCanRead"))
		{
			actor.getFlags().add("PovCanRead");
		}

		if (!actor.getFlags().has("PovReadLimitEducated"))
		{
			actor.getFlags().add("PovReadLimitEducated");
		}
	}

	q.getPovStudyCount <- function ()
	{
		local flags = this.getContainer().getActor().getFlags();
		// PoV's book counter includes Ancient Scrolls read through its book overhaul.
		return ::Math.min(5, flags.getAsInt("PovSkillBookCount") + flags.getAsInt("LegendsScrollCount") + flags.getAsInt("PovTrainingScrollCount"));
	};

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		local studies = this.getPovStudyCount();
		_properties.Bravery += 2 * studies;
		_properties.XPGainMult *= 1.05;
		_properties.XPGainMult *= 1.0 + 0.03 * studies;
	};

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push({
			id = 15,
			type = "text",
			icon = "ui/icons/xp_received.png",
			text = "[color=%positive%]+5%[/color] Experience Gain"
		});
		ret.push(
			{
				id = 13,
				type = "text",
				icon = "ui/icons/scroll_01.png",
				text = "Can read books, with +1 to the max limit."
			}
		);
		local studies = this.getPovStudyCount();
		ret.push({
			id = 14,
			type = "text",
			icon = "ui/icons/scroll_01.png",
			text = "Each Skill Book or scroll read permanently grants +2 Resolve and +3% XP gain, up to 5 reads. Current bonus (" + studies + "/5): [color=%positive%]+" + (2 * studies) + " Resolve and +" + (3 * studies) + "% XP gain[/color]."
		});
		return ret;
	}
})
