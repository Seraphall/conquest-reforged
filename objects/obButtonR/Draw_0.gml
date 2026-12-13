if obGameMaster.activePlayer == obPlayer2 { image_index = 0; }
else { image_index = 1; }
if obGameMaster.turnNumber > 0
{
	draw_self();
	draw_set_font(fnAudioButtons2);
	draw_set_valign(fa_top);
	draw_text(x, y - 10, obPlayer2.turnCount);
	if obGameMaster.activePlayer == obPlayer2 
	{ 
		switch (obGameMaster.lang)
		{
			case "english":
				draw_set_font(fnAudioButtons2);
				draw_text(x - 75, y - 10, "End");
				draw_text(x + 75, y - 10, "Turn");
			break;
			
			case "brazilian":
				draw_set_font(fnAudioButtons2);
				draw_text_transformed(x - 75, y - 10, "Encerrar", 0.75, 0.75, 0);
				draw_text_transformed(x + 75, y - 10, "Turno", 0.75, 0.75, 0);
			break;
		}
	}
}