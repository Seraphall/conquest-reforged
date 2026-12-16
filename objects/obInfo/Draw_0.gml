/// @desc
if toggle == true
{
	draw_self();	
	if roomType == "menu" || roomType == "briefing"
	{
		draw_set_font(fnMenu);
		draw_set_valign(fa_middle);
		switch (obGameMaster.lang)
		{
			case "english":
				scDrawText(x, y + 60, "Guide")
				break;
			case "brazilian":
				scDrawText(x, y + 60, "Guia")
				break;
		}
		draw_set_valign(fa_top);
	}
	else
	{
		draw_set_font(fnAudioButtons2);
		draw_set_valign(fa_middle);
		switch (obGameMaster.lang)
		{
			case "english":
				scDrawText(x, y + 27, "Guide");
				break;
			case "brazilian":
				scDrawText(x, y + 27, "Guia");
				break;
		}
		draw_set_valign(fa_top);	
	}
}



