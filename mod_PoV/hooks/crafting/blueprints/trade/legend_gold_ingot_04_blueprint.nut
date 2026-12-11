::TLW.HooksMod.hook("scripts/crafting/blueprints/legend_gold_ingot_04_blueprint", function ( q )
{
	q.isValid = @(__original) function()
	{
		return false;
	}
});
