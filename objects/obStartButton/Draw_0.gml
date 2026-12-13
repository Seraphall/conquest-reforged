if obGameMaster.turnNumber == 0 
{ 
	draw_self();
	draw_set_font(fnGame);
	draw_set_valign(fa_middle);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(x, y, "Start");
		break;
		
		case "brazilian":
			draw_text(x, y, "Começar");
		break;
	}
}