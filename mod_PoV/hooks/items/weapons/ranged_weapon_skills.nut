local function removeWeaponActive(_paths, _active)
{
	foreach (path in _paths)
	{
		::TLW.HooksMod.hook("scripts/items/weapons/" + path, function (q)
		{
			q.onEquip = @(__original) function ()
			{
				__original();

				local id = ::Legends.Actives.getID(_active);
				local skills = this.m.SkillPtrs.filter(@(_index, _skill) _skill.getID() == id);
				foreach (skill in skills) this.removeSkill(skill);
			};
		});
	}
}

removeWeaponActive([
	"light_crossbow",
	"crossbow",
	"heavy_crossbow",
	"named/named_crossbow"
], ::Legends.Active.LegendStrafingRun);

removeWeaponActive([
	"oriental/handgonne",
	"named/named_handgonne"
], ::Legends.Active.LegendLineThemUp);

removeWeaponActive([
	"hunting_bow",
	"war_bow",
	"masterwork_bow",
	"named/named_warbow"
], ::Legends.Active.LegendFullDraw);
