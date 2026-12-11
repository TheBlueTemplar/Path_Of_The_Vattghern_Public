::TLW.HooksMod.hook("scripts/items/misc/legend_scroll_item", function (q)
{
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
