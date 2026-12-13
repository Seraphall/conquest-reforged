/// @desc
if obGameMaster.turnNumber > 0 && room != rmInfoScreen
{ 
	draw_self(); 
	draw_sprite(spMusicIcon, 0, x, y);
	draw_set_font(fnAudioButtons2);
	draw_set_valign(fa_middle);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(x, y + 25, "Song");
			break;
		case "brazilian":
			draw_text(x, y + 25, "Canção");
			break;
	}
	draw_set_valign(fa_top);
}









