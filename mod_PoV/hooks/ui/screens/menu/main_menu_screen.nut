/*::mods_hookNewObject("ui/screens/menu/main_menu_screen", function(o){
	
    local pov_onScreenShown = o.onScreenShown;
    o.onScreenShown = function ()
    {
        this.m.JSHandle.asyncCall("updatePOVBackgroundImage", ::TLW.ModSettings.getSetting("EnableMainMenuArt").getValue());
        return pov_onScreenShown();
	}
});*/

local function updatePoVMenuLogo()
{
	if (this.m.JSHandle != null)
	{
		this.m.JSHandle.asyncCall("updatePOVLogoImage", ::TLW.Mod.ModSettings.getSetting(::TLW.EnableMainMenuLogoID).getValue());
	}
}

::TLW.HooksMod.hook("scripts/ui/screens/menu/main_menu_screen", function (q)
{
	q.updatePoVMenuLogo <- updatePoVMenuLogo;

	q.updatePoVUI <- function ()
	{
		if (this.m.JSHandle != null)
		{
			this.m.JSHandle.asyncCall("updatePoVUI", ::TLW.Mod.ModSettings.getSetting(::TLW.EnablePovUIID).getValue());
			this.m.JSHandle.asyncCall("updatePoVFonts", ::TLW.Mod.ModSettings.getSetting(::TLW.EnablePovFontsID).getValue());
		}
	};

	q.show = @(__original) function (_animate)
	{
		this.updatePoVUI();
		this.updatePoVMenuLogo();
		__original(_animate);
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/menu/world_menu_screen", function (q)
{
	q.updatePoVMenuLogo <- updatePoVMenuLogo;
	q.show = @(__original) function (_allowSaving = true, _seed = 0)
	{
		this.updatePoVMenuLogo();
		__original(_allowSaving, _seed);
	};
});

::TLW.HooksMod.hook("scripts/ui/screens/menu/tactical_menu_screen", function (q)
{
	q.updatePoVMenuLogo <- updatePoVMenuLogo;
	q.show = @(__original) function (_isRetreatAllowed, _isQuitAllowed, _quitText)
	{
		this.updatePoVMenuLogo();
		__original(_isRetreatAllowed, _isQuitAllowed, _quitText);
	};
});
