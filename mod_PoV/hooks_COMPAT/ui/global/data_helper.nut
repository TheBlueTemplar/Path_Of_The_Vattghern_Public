::mods_hookNewObjectOnce("ui/global/data_helper", function (o)
{
	local convertEntityToUIData = o.convertEntityToUIData;
	o.convertEntityToUIData = function (_entity, _activeEntity)
	{
		local result = convertEntityToUIData(_entity, _activeEntity);
		if (result == null || !("BooksRead" in result) || !("ScrollsRead" in result))
		{
			return result;
		}

		if (::TLW.Reading.getLiteracyError(_entity) != null)
		{
			result.BooksRead = "Can't Read";
			result.ScrollsRead = "Can't Read";
			return result;
		}

		local flags = _entity.getFlags();
		result.BooksRead = flags.getAsInt("PovSkillBookCount") + " / " + ::TLW.Reading.getBookLimit(_entity);
		result.ScrollsRead = (flags.getAsInt("LegendsScrollCount") + flags.getAsInt("PovAncientScrollCount") + flags.getAsInt("PovTrainingScrollCount")).tostring();
		return result;
	};
});
