::mods_hookNewObject("ui/screens/tooltip/tooltip_events", function(o){
	local general_querySettlementStatusEffectTooltipData = o.general_querySettlementStatusEffectTooltipData;
	o.general_querySettlementStatusEffectTooltipData = function (_statusEffectId)
	{
		local tooltip = general_querySettlementStatusEffectTooltipData(_statusEffectId);
		if (!::TLW.PovSituation || tooltip == null)
		{
			return tooltip;
		}

		// At this point Legends and the individual situation have both added their rows.
		local situation = this.World.State.getCurrentTown().getSituationByID(_statusEffectId);
		return ::TLW.SituationTooltip.addDynamicRows(situation, tooltip);
	};

	local appendCampUpgradeWarning = function (_tooltip)
	{
		if (_tooltip == null) return _tooltip;

		foreach (row in _tooltip)
		{
			if (row.type != "description") continue;

			row.text += "\n\n[color=" + ::Const.UI.Color.povTooltipRed + "]You can choose up to " + ::TLW.CampUpgradePurchaseLimit + " camping upgrades. Decisions made are final, you have to be selective about what upgrades you want.[/color]";
			break;
		}
		return _tooltip;
	};

	local onQueryFollowerTooltipData = o.onQueryFollowerTooltipData;
	o.onQueryFollowerTooltipData = function (_followerID)
	{
		local tooltip = onQueryFollowerTooltipData(_followerID);
		return typeof _followerID == "integer" ? appendCampUpgradeWarning(tooltip) : tooltip;
	};

	
    local pov_general_queryUIElementTooltipData = o.general_queryUIElementTooltipData;
    o.general_queryUIElementTooltipData = function (_entityId, _elementId, _elementOwner)
    {
		
        switch (_elementId)
        {
			case "world-town-screen.hire-dialog-module.PurchaseCampToolsButton":
				return appendCampUpgradeWarning(pov_general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner));

            case "character-screen.right-panel-header-module.PerkPlanScreenBooks":
            case "character-screen.right-panel-header-module.PerkPlanScreenScrolls":
            {
                local tooltip = pov_general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner);
                if (!::TLW.hasFOTN && tooltip != null)
                {
                    local isReadingLimit = _elementId == "character-screen.right-panel-header-module.PerkPlanScreenBooks";
                    foreach (row in tooltip)
                    {
                        if (row.type == "title")
                        {
                            row.text = isReadingLimit ? "Books and Scrolls" : "Scrolls Read";
                        }
                        if (row.type == "description")
                        {
                            row.text = isReadingLimit
                                ? "Total books and scrolls read out of this character's shared lifetime limit."
                                : "Scrolls read, including Ancient Scrolls. These are also included in the Books and Scrolls total.";
                        }
                    }
                }
                return tooltip;
            }

            // Combat Difficulties
            case "menu-screen.new-campaign.EasyDifficulty":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "Beginner Difficulty"
                },
                {
                    id = 2,
                    type = "description", //Enemy scaling is same as normal, but 25% easier per bro.
                    text = "We all start somewhere.\n\n Enemy scaling rarely matches your own company strength one-to-one, often giving you an innate advantage in battles. Your fighters will gain bonus experience and retreating from battle is easier and less risky. You have a slight base positive hitchance modifier while your enemies have a negative one.\n\n [color="+ ::Const.UI.Color.povTooltipBlue +"] Combat difficulty affects most mechanics of PoV. On beginner difficulty, most effects buffing enemies will not appear, while enemy mutations will be very rare. Corpse and mutagen drop rates are also increased. It is easier to make a vattghern. [/color]\n\nRecommended for players new to the game or still learning."
                }
            ];

        case "menu-screen.new-campaign.NormalDifficulty":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "Veteran Difficulty"
                },
                {
                    id = 2,
                    type = "description",
                    text = "Provides for a balanced playing experience that can be quite challenging at times.\n\n Enemy scaling typically matches your company strength one-to-one. You may experience some difficult fights, but rarely anything you cannot handle — unless you seek one out. You have a slight base positive hitchance modifier for all attacks against your enemies.\n\n [color="+ ::Const.UI.Color.povTooltipBlue +"] Combat difficulty affects most mechanics of PoV. On normal difficulty, most enemy monsters are buffed, but enemy mutations are still quite rare. Corpse and mutagen drop rates are very slightly increased. Xp gain is reduced by 5%. [/color]\n\nRecommended for players who enjoy a firm but fair experience in battles."
                }
            ];

        case "menu-screen.new-campaign.HardDifficulty":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "[color="+ ::Const.UI.Color.povTooltipRed +"]Expert Difficulty[/color]"
                },
                {
                    id = 2,
                    type = "description",
                    text = "The odds are against you. This is the intended difficulty and the one Legends is balanced around.\n\n Scaling is easier early game, then 1.5x as hard as normal for mid to late game. Enemies have a slight base hitchance modifier to strike you. \n\n [color="+ ::Const.UI.Color.povTooltipBlue +"] Combat difficulty affects most mechanics of PoV, which is designed and balanced around expert difficulty. All the mechanics of PoV are present, and all chances (corpse,mutation etc.) are at their base value. Xp gain is reduced by 10%. Expect this to be a fair challenge. [/color]\n\nRecommended for players who have mastered Vanilla and enjoy a tough, yet tactical experience."
                }
            ];

        case "menu-screen.new-campaign.LegendaryDifficulty":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "[color="+ ::Const.UI.Color.povTooltipRed +"]Death March[/color]"
                },
                {
                    id = 2,
                    type = "description",
                    text = "[color="+ ::Const.UI.Color.povTooltipGray +"](Same as Legendary Difficulty)[/color] Evil lurks in every corner — this is where legends are forged.\n\n All enemies gain new perks, some have new effects entirely. Scaling and mechanics is about that of Expert early game, but will rapidly increase mid-late game. Expect to see more champions earlier and harder enemies much sooner — along with the experience and equipment they bring... \n\n [color="+ ::Const.UI.Color.povTooltipRed +"] Combat difficulty affects many different mechanics of PoV. Death March is the \"hard\" mode of this mod. Most drop chances are lower, it is harder to get a vattghern, and enemy mutations will appear much more often! Xp gain is reduced by 15%. This is meant to be hard, so only complain if it isn\'t! [/color]\n\n Recommended for those who enjoy a tactical challenge and can accept losses for a greater good."
                }
            ];

        // ECONOMIC DIFFICULTIES
        case "menu-screen.new-campaign.EasyDifficultyEconomic": 
            return [
                {
                    id = 1,
                    type = "title",
                    text = "Beginner Difficulty"
                },
                {
                    id = 2,
                    type = "description",
                    text = "We all start somewhere. Markets are well stocked, towns offer more recruits, and deserters leave their equipment behind.\n\n[color="+ ::Const.UI.Color.povTooltipBlue +"]Beginner is PoV's most forgiving economic difficulty. Hiring, wages, tryouts, and most town services cost less. Contracts and battle loot are more generous, and healing and repairs are faster than on higher economic difficulties.[/color]\n\nRecommended if you are learning how to manage a company."
                }
            ];

        case "menu-screen.new-campaign.NormalDifficultyEconomic":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "Veteran Difficulty"
                },
                {
                    id = 2,
                    type = "description",
                    text = "Trade is steady, and most towns offer a good choice of recruits. Deserters leave their equipment behind.\n\n[color="+ ::Const.UI.Color.povTooltipBlue +"]Veteran gives you room to recover while making you budget for growth. Hiring, wages, and tryouts cost more than on Beginner, while most town services and camp work use their standard rates. Contracts pay a little less, and healing and repairs take longer.[/color]\n\nRecommended for a steady campaign where spending decisions matter."
                }
            ];

        case "menu-screen.new-campaign.HardDifficultyEconomic":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "[color="+ ::Const.UI.Color.povTooltipRed +"]Expert Difficulty[/color]"
                },
                {
                    id = 2,
                    type = "description",
                    text = "Good recruits are harder to come by, and deserters take their equipment with them. Plan for longer recovery between fights.\n\n[color="+ ::Const.UI.Color.povTooltipBlue +"]Expert puts pressure on both income and upkeep. Hiring, wages, treatment, and other town services cost more. Contracts and battle loot bring in less, shops carry fewer goods, and camp work takes longer. PoV is balanced around expert difficulty, so ideally you would get a decent challenge here.[/color]\n\nRecommended if you want to budget for losses and think carefully about when to expand."
                }
            ];

        case "menu-screen.new-campaign.LegendaryDifficultyEconomic":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "[color="+ ::Const.UI.Color.povTooltipRed +"]Depression[/color]"
                },
                {
                    id = 2,
                    type = "description",
                    text = "[color="+ ::Const.UI.Color.povTooltipGray +"](Same as Legendary Difficulty)[/color]\n\nTowns have few recruits to spare, and deserters take their equipment with them. Healing and repairs are especially slow away from camp.\n\n[color="+ ::Const.UI.Color.povTooltipRed +"]Depression is PoV\'s harshest economic difficulty. Hiring, tryouts, wages, and town services are expensive, while contracts and battle loot bring in far less. Supplies are scarce, stash space is tight, and camp work is slow. Even a victory - if costly - can leave the company struggling to pay its next wages.[/color]\n\nRecommended if you want a real economic challenge throughout the campaign, and especially the early/midgame parts."
                }
            ];

        // STARTING SUPPLIES OPTIONS   
        case "menu-screen.new-campaign.EasyDifficultyBudget":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "High Starting Resources"
                },
                {
                    id = 2,
                    type = "description",
                    text = "You\'ll start with more crowns, stash space and resources of your chosen story origin. \n\n [color="+ ::Const.UI.Color.povTooltipBlue +"] Note that in PoV, starting resources on \"High\" are lowered. [/color] \n\nRecommended for new players or those who do not wish to manage their inventory at all."
                }
            ];

        case "menu-screen.new-campaign.NormalDifficultyBudget":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "Medium Starting Resources"
                },
                {
                    id = 2,
                    type = "description",
                    text = "You\'ll start with half the regular starting resources of your chosen story origin. \n\n [color="+ ::Const.UI.Color.povTooltipBlue +"] Note that in PoV, starting resources on \"Medium\" are slightly lowered. [/color] \n\nRecommended for a balanced experience."
                }
            ];

        case "menu-screen.new-campaign.HardDifficultyBudget":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "Low Starting Resources"
                },
                {
                    id = 2,
                    type = "description",
                    text = "You\'ll start with reduced stash space and no bonus resources for your starting story origin. \n\nRecommended for experienced players who wish to build their company from the ground up by themselves."
                }
            ];

        case "menu-screen.new-campaign.LegendaryDifficultyBudget":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "[color="+ ::Const.UI.Color.povTooltipRed +"]No Starting Resources[/color]"
                },
                {
                    id = 2,
                    type = "description",
                    text = "You\'ll start without crowns or resources, unless your starting story origin takes pity and gives them to you. \n\nRecommended for those who have a keen logistic mind and can manage an inventory well."
                }
            ];

        // IRONMAN MODE ADDITIONAL EXPLANATION / WARNING
        case "menu-screen.new-campaign.Ironman":
            return [
                {
                    id = 1,
                    type = "title",
                    text = "Ironman"
                },
                {
                    id = 2,
                    type = "description",
                    text = "Not recommended in Legends. Ironman mode disables manual saving. Only a single save will exist for the company, and the game is automatically saved during the game and on exiting it. Losing the whole company means losing the save. Not recommended in while playing Legends due to possible save corruptions. \n\n [color="+ ::Const.UI.Color.povTooltipBlue +"] Not recommended to have it on with PoV, or heavily modded battle brothers in general, as possible issues, bugs, and save corruptions can ruin your run. [/color]\n\n Note that on weaker computers autosaves may result in the game pausing for a few seconds."
                }
            ];

        }

        return pov_general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner);
	}

    // DO NOTHING
});
