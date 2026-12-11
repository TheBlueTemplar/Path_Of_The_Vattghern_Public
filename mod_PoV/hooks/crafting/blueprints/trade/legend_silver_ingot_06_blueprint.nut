::TLW.HooksMod.hook("scripts/crafting/blueprints/legend_silver_ingot_06_blueprint", function ( q )
{
	// Remove Legends Silver ingots - Keep mine (mueheh)
	q.isValid = @(__original) function()
	{
		return false;
	}
});
