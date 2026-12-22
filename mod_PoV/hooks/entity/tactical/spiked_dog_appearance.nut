foreach (breed in ["wardog", "warhound"])
{
	::TLW.HooksMod.hook("scripts/entity/tactical/" + breed, function (q) {
		q.onFactionChanged = @(__original) function ()
		{
			__original();
			if (this.hasSprite("helmet"))
			{
				this.getSprite("helmet").setHorizontalFlipping(!this.isAlliedWithPlayer());
			}
		}

		q.onDeath = @(__original) function ( _killer, _skill, _tile, _fatalityType )
		{
			local helmet = this.getItems().getItemAtSlot(::Const.ItemSlot.Head);
			local corpseBrush = helmet != null && helmet.getID() == "armor.head.pov_spiked_dog_helmet"
				? this.getItems().getAppearance().HelmetCorpse : "";
			__original(_killer, _skill, _tile, _fatalityType);
			if (_tile != null && corpseBrush != "" && _fatalityType != ::Const.FatalityType.Decapitated)
			{
				local decal = _tile.spawnDetail(corpseBrush, ::Const.Tactical.DetailFlag.Corpse, this.m.IsCorpseFlipped);
				decal.setBrightness(0.9);
				decal.Scale = 0.95;
			}
		}
	});
}
