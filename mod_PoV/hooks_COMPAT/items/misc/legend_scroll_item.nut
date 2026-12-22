::TLW.HooksMod.hook("scripts/items/misc/legend_scroll_item", function (q)
{
	q.isAbleToUseScroll = @(__original) function (_actor)
	{
		local error = ::TLW.Reading.getUseError(_actor);
		return error == null ? __original(_actor) : error;
	};

	q.applySideEffect = @() function (_actor)
	{
		::TLW.Reading.applyBurnout(_actor, this.getCooldown());
	};

	q.gainExperience = @() function (_actor)
	{
		local xp = ::Math.rand(100, 150);
		_actor.addXP(xp);
		return "You gain [color=" + ::Const.UI.Color.PositiveValue + "]" + xp + "[/color] experience.";
	};

	q.getTooltip = @(__original) function ()
	{
		local tooltip = __original();
		foreach (row in tooltip)
		{
			if (row.id == 67)
			{
				row.text = ::TLW.Reading.getCooldownText(this.getCooldown());
				break;
			}
		}
		::TLW.Reading.addTooltip(tooltip);
		return tooltip;
	};

	q.onUse = @(__original) function (_actor, _item = null)
	{
		local result = __original(_actor, _item);
		if (result == true)
		{
			_actor.getFlags().increment("PovTrainingScrollCount");
		}
		return result;
	};
});
