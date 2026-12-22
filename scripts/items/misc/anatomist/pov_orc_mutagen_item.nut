this.pov_orc_mutagen_item <- this.inherit("scripts/items/misc/anatomist/pov_anatomist2_potion_item", {
	m = {},
	function create()
	{
		this.pov_anatomist2_potion_item.create();
		this.m.ID = "misc.pov_orc_mutagen";
		this.m.Name = "Mutagen: Orc";
		this.m.Description = "This brutish mutagen infuses the vatt\'ghern with the primal strength and ferocity of the orcish horde. The transformation grants the ability to [color=" + this.Const.UI.Color.povTooltipRed + "]wield heavy orc weapons without succumbing to fatigue[/color] and enables a [color=" + this.Const.UI.Color.povTooltipRed + "]devastating charge[/color] that can stun foes. The user\'s [color=" + this.Const.UI.Color.povTooltipRed + "]attacks are also more powerful[/color], and their aggression is further heightened if they are injured.\n\nHowever, this raw power comes at the expense of finesse: [color=" + this.Const.UI.Color.povTooltipRed + "]ranged attacks become harder to avoid, and the chaos of battle leaves them increasingly exposed to melee strikes when surrounded[/color]. A gift of unrelenting aggression, but one that demands careful positioning to unleash its full potential.";
		this.m.IconLarge = "";
		this.m.Icon = "consumables/mutations/pov_potion_orc.png";
		this.m.Value = 500;
	}

	function getTooltip()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.getIconLarge() != null)
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIconLarge(),
				isLarge = true
			});
		}
		else
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}


		result.push({
			id = 65,
			type = "text",
			icon = "ui/tooltips/warning.png",
			text = "Mutates the body, causing severe sickness"
		});

		result.push({
			id = 65,
			type = "text",
			icon = "ui/tooltips/warning.png",
			text = "Must be a Vatt\'ghern or a Mutant, and not already used this mutagen."
		});

		return result;
	}

	function onUse( _actor, _item = null )
	{
		return ::TLW.MutatePlayer.mutatePlayer(_actor, ::TLW.PlayerMutation.Orc);
	}

});
