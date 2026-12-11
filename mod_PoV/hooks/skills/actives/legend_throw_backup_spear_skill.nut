::TLW.HooksMod.hook("scripts/skills/actives/legend_throw_backup_spear_skill", function (q) {

	q.onUpdate = @(__original) function (_properties)
	{
		__original(_properties);
		this.m.IsHidden = true;
	}

	q.isUsable = @(__original) function ()
	{
		return false;
	}

});
