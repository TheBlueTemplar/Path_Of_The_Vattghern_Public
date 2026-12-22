::TLW.HooksMod.hook("scripts/items/misc/legend_ancient_scroll_item", function (q)
{
	q.create = @(__original) function ()
	{
		__original();
		this.m.Description = "A torn scroll containing knowledge unseen for centuries. A literate mercenary can study it to learn the listed perk group.";
	};

	q.isAbleToUseScroll = @() function (_actor)
	{
		return this.legend_skill_book.isAbleToUseScroll(_actor);
	};
});
