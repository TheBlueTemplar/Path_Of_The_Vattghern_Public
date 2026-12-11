::TLW.HooksMod.hook("scripts/crafting/blueprints/legend_gold_ingot_01_blueprint", function ( q )
{
	// Remove Legends Silver ingots - Keep mine (mueheh)
	q.isValid = @(__original) function()
	{
		return false;
	}
});
