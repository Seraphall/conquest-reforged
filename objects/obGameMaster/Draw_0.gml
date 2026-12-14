if room == rmTitleScreen
{
	draw_sprite(spConquestLogo, 0, (room_width / 2), (room_height / 2) - 100);
	draw_sprite(spReforgedLogo, 0, (room_width / 2) - 10, (room_height / 2));	
}

if room != rmGameOver && room != rmInfoScreen
{
	if turnNumber > 0
	{
		draw_set_valign(fa_top);
		draw_set_font(fnAudioButtons2);
		draw_text(950, 860, turnNumber);
		scCampaignHudDraw(); //survival levels: turns left to hold
	}
}