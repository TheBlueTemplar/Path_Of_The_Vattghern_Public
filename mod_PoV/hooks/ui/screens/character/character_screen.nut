::TLW.HooksMod.hook("scripts/ui/screens/character/character_screen", function (q)
{
	q.updatePoVUI <- function ()
	{
		if (this.m.JSHandle != null)
		{
			this.m.JSHandle.asyncCall("updatePoVUI", ::TLW.Mod.ModSettings.getSetting(::TLW.EnablePovUIID).getValue());
			this.m.JSHandle.asyncCall("updatePoVFonts", ::TLW.Mod.ModSettings.getSetting(::TLW.EnablePovFontsID).getValue());
		}
	};

	q.show = @(__original) function ()
	{
		this.updatePoVUI();
		__original();
	};
});
