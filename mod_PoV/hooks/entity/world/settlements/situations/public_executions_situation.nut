::TLW.HooksMod.hook("scripts/entity/world/settlements/situations/public_executions_situation", function(q)
{
	q.onUpdate = @(__original) function (_modifiers)
	{
		__original(_modifiers);
		_modifiers.RarityMult *= 1.10;
	};

	q.onUpdateDraftList = @(__original) function (_draftList)
	{
		__original(_draftList);
		::Legends.Array.extend(_draftList, this.m.IsSouthern ? ::Legends.Background.ExecutionerSouthern : ::Legends.Background.Executioner, 4);
	};
});
