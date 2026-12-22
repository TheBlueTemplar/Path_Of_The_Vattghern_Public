::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/legend_merc_company_disbands_situation", function(q)
{
	q.create = @(__original) function ()
	{
		__original();
		this.m.Description += "\n\nOn arrival, clears Ambushed Trade Routes, Abducted Children, Disappearing Villagers, Raided, and Unhold Attacks if they are present.";
	};
});
