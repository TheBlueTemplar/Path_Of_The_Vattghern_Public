local prosthetics = ::Legends.Profession.LegendProsthetics;
local prostheticsID = ::Legends.Professions.getID(prosthetics);
local inventorID = ::Legends.Backgrounds.getID(::Legends.Background.LegendInventor);

local special = ::Legends.BackgroundProfessionTrees.LegendInventor.Profession.Special;
if (special.find(prosthetics) == null)
{
	special.push(prosthetics);
}

local isInventor = function (_bro)
{
	local background = _bro.getBackground();
	return background != null && background.getID() == inventorID;
};

local isAllowed = ::Legends.Professions.Branches.isAllowed;
::Legends.Professions.Branches.isAllowed = function (_bro, _profession)
{
	if (_profession == prosthetics && !isInventor(_bro)) return false;
	return isAllowed(_bro, _profession);
};

// Prosthetic events use this check to pick who can make the replacement.
local hasProfession = ::Legends.Professions.has;
::Legends.Professions.has = function (_target, _profession)
{
	if (_profession == prosthetics)
	{
		local container = ::Legends.Professions.getContainer(_target, "on get");
		return isInventor(container.getActor()) && container.hasSkill(prostheticsID);
	}
	return hasProfession(_target, _profession);
};

local canCraftProsthetics = function ()
{
	return ::Legends.Array.any(::World.getPlayerRoster().getAll(), @(_bro) ::Legends.Professions.has(_bro, prosthetics));
};

::mods_hookBaseClass("crafting/blueprint", function (o)
{
	while (!("ID" in o.m)) o = o[o.SuperName];

	local requirementsMet = o.requirementsMet;
	o.requirementsMet = function (_ids)
	{
		if (this.getCategory() == prosthetics && _ids.find(prostheticsID) != null)
		{
			return canCraftProsthetics();
		}
		return requirementsMet(_ids);
	};

	local craft = o.craft;
	o.craft = function ()
	{
		if (this.getCategory() == prosthetics && !canCraftProsthetics()) return;
		return craft();
	};
});

::TLW.HooksMod.hook("scripts/skills/backgrounds/legend_inventor_background", function (q)
{
	q.getTooltip = @(__original) function ()
	{
		local tooltip = __original();
		tooltip.push({
			id = 13,
			type = "text",
			icon = "ui/icons/pov_extra_special.png",
			text = "Can Make Prosthetics for Injured Bros"
		});
		return tooltip;
	};
});
