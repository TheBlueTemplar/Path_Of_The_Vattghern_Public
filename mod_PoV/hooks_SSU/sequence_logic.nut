// Stop at the item entry point so SSU cannot apply a Sequence after removing the actor.
::TLW.HooksMod.hook("scripts/items/misc/anatomist/ssu_sequence_item", function(q)
{
	q.onUse = @(__original) function(_actor, _item = null)
	{
		if (_actor.getFlags().getAsInt("pov_ActiveMutations") < 1)
		{
			return __original(_actor, _item);
		}

		_actor.getItems().transferToStash(::World.Assets.getStash());
		_actor.getSkills().onDeath(::Const.FatalityType.Suicide);
		::Legends.addFallen(_actor, "Died to Conflicting Mutations");
		::World.getPlayerRoster().remove(_actor);
		return true;
	}
});

// FROM HERE BELOW: REMOVE SSU SEQUENCES (OPTIONAL)
// Also similar shit on alchemist_building.nut

local doPotionDrop = ::Mod_Sellswords.doPotionDrop;
::Mod_Sellswords.doPotionDrop = function (_killer, _skill, _tile, _fatalityType, chance, item)
{
	if (::TLW.hasSSU && ::TLW.SSUTweaks)
	{
		return;
	}
	doPotionDrop(_killer, _skill, _tile, _fatalityType, chance, item);
}

local doHostileSequencePotionDrop = ::Mod_Sellswords.doHostileSequencePotionDrop;
::Mod_Sellswords.doHostileSequencePotionDrop = function(_killer, _skill, _tile, _fatalityType, _actor)
{
	if (::TLW.hasSSU && ::TLW.SSUTweaks)
	{
		return;
	}
	doHostileSequencePotionDrop(_killer, _skill, _tile, _fatalityType, _actor);
}

// These helpers give hostile units both their Sequence and its associated perks.
foreach (name in ["add_direwolf", "add_serpent", "add_ghoul", "add_spider", "add_unhold",
	"add_orc", "add_necrosavant", "add_goblin", "add_basilisk", "add_hyena"])
{
	local addHostileSequence = ::Mod_Sellswords[name];
	::Mod_Sellswords[name] = function(_actor, _complete)
	{
		if (!::TLW.SSUTweaks)
		{
			return addHostileSequence(_actor, _complete);
		}
	}
}
