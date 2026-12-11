::TLW.HooksMod.hook("scripts/crafting/blueprints/legend_silver_ingot_07_blueprint", function ( q )
{
	q.isValid = @(__original) function()
	{
		return false;
	}
});
