::TLW.HooksMod.hook("scripts/entity/world/settlements/buildings/alchemist_building", function( q ) {

	q.fillStash = @( __original ) function(_list, _stash, _priceMult, _allowDamagedEquipment = false)
	{
	    // some mods can call fillStash with a null list
        if (_list == null) {
            __original(_list, _stash, _priceMult, _allowDamagedEquipment);
            return;
        }

		if (::World.Flags.has("FirstMutantKilled"))
		{	
			// VATTGHERN MUTAGENS
			_list.extend([
				{
					R = 97,
					P = 38.0,
					S = "misc/anatomist/pov_unhold_mutagen_item"
				},
				{
					R = 97,
					P = 38.0,
					S = "misc/anatomist/pov_necromancy_mutagen_item"
				},
				{
					R = 96,
					P = 33.0,
					S = "misc/anatomist/pov_spider_mutagen_item"
				},
				{
					R = 96,
					P = 33.0,
					S = "misc/anatomist/pov_skeleton_mutagen_item"
				},
				{
					R = 97,
					P = 38.0,
					S = "misc/anatomist/pov_serpent_mutagen_item"
				},
				{
					R = 98,
					P = 42.0,
					S = "misc/anatomist/pov_schrat_mutagen_item"
				},
				{
					R = 96,
					P = 33.0,
					S = "misc/anatomist/pov_orc_mutagen_item"
				},
				{
					R = 98,
					P = 42.0,
					S = "misc/anatomist/pov_vampire_mutagen_item"
				},
				{
					R = 98,
					P = 33.0,
					S = "misc/anatomist/pov_lindwurm_mutagen_item"
				},
				{
					R = 97,
					P = 38.0,
					S = "misc/anatomist/pov_sandgolem_mutagen_item"
				},
				{
					R = 98,
					P = 42.0,
					S = "misc/anatomist/pov_hexe_mutagen_item"
				},
				{
					R = 96,
					P = 33.0,
					S = "misc/anatomist/pov_goblin_mutagen_item"
				},
				{
					R = 96,
					P = 33.0,
					S = "misc/anatomist/pov_ghoul_mutagen_item"
				},
				{
					R = 97,
					P = 38.0,
					S = "misc/anatomist/pov_ghost_mutagen_item"
				},
				{
					R = 96,
					P = 33.0,
					S = "misc/anatomist/pov_direwolf_mutagen_item"
				},
				{
					R = 97,
					P = 38.0,
					S = "misc/anatomist/pov_basilisk_mutagen_item"
				},
				{
					R = 96,
					P = 33.0,
					S = "misc/anatomist/pov_alp_mutagen_item"
				}
			]);
		}

		_list.extend([
			// TOG ITEMS
			/*{
				R = 97,
				P = 4.0,
				S = "misc/vampire_dust_item"
			},*/
			{
				R = 94,
				P = 3.2,
				S = "misc/pov_distilled_alcohol_item"
			},
			{
				R = 95,
				P = 2.5,
				S = "misc/unhold_heart_item"
			},
			{
				R = 95,
				P = 2.5,
				S = "misc/third_eye_item"
			},
			{
				R = 95,
				P = 1.5,
				S = "misc/sulfurous_rocks_item"
			},
			// OTHER ITEMS
			{
				R = 98,
				P = 1.25,
				S = "misc/anatomist/pov_beautiful_potion_item" //those are called by the script path, not ID
				//meme item
			},
		]);

		// NEW AMMO
		_list.extend([
			{
				R = 75,
				P = 1.0,
				S = "ammo/pov_silver_bullets_bag"
			}
		]);
		
		__original( _list, _stash, _priceMult, _allowDamagedEquipment);
		
		// Remove SSU Sequences from shops (ingame option)
		if (::TLW.hasSSU && ::TLW.SSUTweaks)
		{
			// Remove uneeded items (more simple, blunt method)
			for (local i = _list.len() - 1; i >= 0; i--) 
			{
			    if (_list[i].S == "misc/anatomist/ssu_alp_sequence_item" || _list[i].S == "misc/anatomist/ssu_direwolf_sequence_item" || _list[i].S == "misc/anatomist/ssu_goblin_sequence_item" || _list[i].S == "misc/anatomist/ssu_nachzehrer_sequence_item" || _list[i].S == "misc/anatomist/ssu_orc_sequence_item" || _list[i].S == "misc/anatomist/ssu_serpent_sequence_item" || _list[i].S == "misc/anatomist/ssu_unhold_sequence_item" || _list[i].S == "misc/anatomist/ssu_webknecht_sequence_item")
			    {
			        _list.remove(i);
			    }
			}

			// Filtering method, doesnt really work...
			/*for (local i = _list.len() - 1; i >= 0; i--)
			{
			    local s = _list[i].S;
			    if (s == "misc/anatomist/alp_sequence_item" ||
			        s == "misc/anatomist/direwolf_sequence_item" ||
			        s == "misc/anatomist/goblin_sequence_item" ||
			        s == "misc/anatomist/nachzehrer_sequence_item" ||
			        s == "misc/anatomist/orc_sequence_item" ||
			        s == "misc/anatomist/serpent_sequence_item" ||
			        s == "misc/anatomist/unhold_sequence_item" ||
			        s == "misc/anatomist/webknecht_sequence_item")
			    {
			        _list.remove(i);
			    }
			}*/
		}
		
	}

});