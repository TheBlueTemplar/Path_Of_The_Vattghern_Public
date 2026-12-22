local wardogCoat = "A reinforced leather coat protects the body from bites and cuts, but the weight tires the dog sooner and slows its reactions.";
local heavyCoat = "A thick hide coat offers the strongest protection for the body, but the extra weight leaves the dog with less stamina and slower reactions.";
local sighthoundCoat = "A light, closely fitted coat protects the body while leaving the hound most of its stamina and quick reactions.";

local armorStats = [
	["scripts/items/armor/special/wardog_armor", 70, -10, 5, wardogCoat],
	["scripts/items/armor/special/wardog_heavy_armor", 110, -15, 10, heavyCoat],
	["scripts/items/armor/legend_sighthound_armor", 60, -5, 2, sighthoundCoat]
];

foreach (stats in armorStats)
{
	local condition = stats[1];
	local fatigueModifier = stats[2];
	local initiativePenalty = stats[3];
	local description = stats[4];

	::TLW.HooksMod.hook(stats[0], function (q) {
		q.create = @(__original) function ()
		{
			__original();
			this.m.Condition = condition;
			this.m.ConditionMax = condition;
			this.m.StaminaModifier = fatigueModifier;
			this.m.Description = description;
		}


		q.onEquip = @(__original) function ()
		{
			__original();
			local actor = this.getContainer().getActor();
			if (actor != null)
			{
				::TLW.updateLegendaryDogBattleForged(actor, true);
			}
		}

		q.onUnequip = @(__original) function ()
		{
			local actor = this.getContainer().getActor();
			__original();
			if (actor != null)
			{
				::TLW.updateLegendaryDogBattleForged(actor, false);
			}
		}

		q.onUpdateProperties = @(__original) function (_properties)
		{
			local stamina = _properties.Stamina;
			__original(_properties);
			// Replace the Initiative loss from this coat's weight with its fixed penalty.
			_properties.InitiativeFatigueOffset += initiativePenalty - (stamina - _properties.Stamina);
		}
	});
}

local function describeArmor(_script, _description, _append = false)
{
	::TLW.HooksMod.hook(_script, function (q) {
		q.create = @(__original) function ()
		{
			__original();
			if (_append)
			{
				local armorSentence = this.m.Description.find(" This one wears");
				if (armorSentence != null)
				{
					this.m.Description = this.m.Description.slice(0, armorSentence);
				}
				this.m.Description += " " + _description;
			}
			else
			{
				this.m.Description = _description;
			}
		}
	});
}

describeArmor("scripts/items/misc/wardog_armor_upgrade_item", "A leather coat that protects the body in combat but weighs the dog down and slows its reactions. A Sighthound wears a lighter cut that leaves it more agile.");
describeArmor("scripts/items/misc/wardog_heavy_armor_upgrade_item", heavyCoat);

foreach (breed in ["wardog", "warhound"])
{
	describeArmor("scripts/items/accessory/legend_armored_" + breed + "_item", wardogCoat, true);
	describeArmor("scripts/items/accessory/legend_heavily_armored_" + breed + "_item", heavyCoat, true);
}
describeArmor("scripts/items/accessory/legend_armored_sighthound_item", sighthoundCoat, true);
