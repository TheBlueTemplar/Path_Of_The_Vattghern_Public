local script = "scripts/entity/world/settlements/situations/legends_off_book_deal_situation";
if (::IO.enumerateFiles("scripts/entity/world/settlements/situations").find(script) != null)
{
	::TLW.HooksMod.hook(script, function(q)
	{
		// hohoho blank hook hahaha
	});
}
