::TLW.HooksMod.hook("scripts/states/world/camp_manager", function (q)
{
	q.canBuildingWorkCurrently = @(__original) function (_building, _requireCamping = false, _notDangerous = false)
	{
		return this.m.IsEscorting ? _building.Camping() : __original(_building, _requireCamping, _notDangerous);
	};

	q.onEscort = @(__original) function (_escorting)
	{
		if (this.m.IsEscorting && !_escorting)
		{
			// Legends only pays out escort work if it considers the camp active on arrival.
			this.m.IsCamping = true;
		}
		else if (_escorting && !this.m.IsEscorting)
		{
			this.m.IsCamping = false;
			this.m.LastCampingUpdateText = [];
		}

		__original(_escorting);
		if (_escorting) this.m.StartedWhileEscorting = true;
	};

	q.onDeserialize = @(__original) function (_in)
	{
		__original(_in);
		if (this.m.IsEscorting) this.m.IsCamping = false;
	};

	q.completeCamping = @(__original) function (_predicate)
	{
		if (!this.m.WasCampingWhileEscorting) return __original(_predicate);

		// Treat each station's results like ordinary camp work, including Patrol discoveries.
		this.m.StartedWhileEscorting = true;
		this.m.WasCampingWhileEscorting = false;
		try
		{
			__original(@(_, building) building.Camping());
		}
		catch (error)
		{
			this.m.WasCampingWhileEscorting = true;
			throw error;
		}
		this.m.WasCampingWhileEscorting = true;
	};

	q.getCampingUpdateText = @(__original) function ()
	{
		if (this.m.IsEscorting)
		{
			// Space out full work ticks so stations keep their normal yields and rolls per work hour.
			local time = ::World.getTime();
			local currentHour = ::Math.floor(time.Time.tofloat() / time.SecondsPerHour);
			local startHour = ::Math.floor((time.Time - this.getElapsedTime()) / time.SecondsPerHour);
			local hours = currentHour - startHour;
			local rate = ::Const.Difficulty.EscortCampWorkMult;
			if (::Math.floor(hours * rate) <= ::Math.floor((hours - 1) * rate))
				return this.getLastCampingUpdateText();
		}

		return __original();
	};

	q.getElapsedHours = @(__original) function ()
	{
		local hours = __original();
		return this.m.IsEscorting || this.m.StartedWhileEscorting
			? hours * ::Const.Difficulty.EscortCampWorkMult : hours;
	};

	q.getCampTimeHours = @(__original) function ()
	{
		local hours = __original();
		return this.m.StartedWhileEscorting ? hours * ::Const.Difficulty.EscortCampWorkMult : hours;
	};
});

::TLW.HooksMod.hook("scripts/states/world/asset_manager", function (q)
{
	q.update = @(__original) function (_worldState)
	{
		// Legends only updates the camp here when the company is stationary and encamped.
		local camp = ::World.Camp;
		local wasCamping = camp.isCamping();
		__original(_worldState);
		if (wasCamping) return;

		local escort = ::World.State.getEscortedEntity();
		if (camp.m.IsEscorting || (escort != null && !escort.isNull()))
			camp.update(_worldState);
	};
});

::TLW.HooksMod.hook("scripts/states/world_state", function (q)
{
	q.onCamp = @(__original) function ()
	{
		if (::World.Camp.m.IsEscorting) return;
		__original();
	};
});

::TLW.HooksMod.hook("scripts/entity/world/camp/buildings/scout_building", function (q)
{
	q.setModifiers = @(__original) function ()
	{
		__original();
		this.m.IsWorkDangerous = true;
	};
});

::TLW.HooksMod.hook("scripts/entity/world/camp/camp_building", function (q)
{
	q.getSortedRoster = @(__original) function ()
	{
		local rows = __original();
		if (!::World.Camp.m.IsEscorting) return rows;

		local brothers = {};
		foreach (bro in ::World.getPlayerRoster().getAll())
			brothers[bro.getID()] <- bro;

		foreach (row in rows)
		{
			if (row.IsUnableToWork && (row.id in brothers))
				row.IsUnableToWork = this.isRecovering(brothers[row.id]);
		}
		return rows;
	};
});
