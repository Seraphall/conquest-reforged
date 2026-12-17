if room == rmTitleScreen
{
	draw_sprite(spConquestLogo, 0, (room_width / 2), (room_height / 2) - 100);
	draw_sprite(spReforgedLogo, 0, (room_width / 2) - 10, (room_height / 2));	
	//Key hints (were on the Guide's old Welcome page), under the Hot Seat button
	if !instance_exists(obNet) || obNet.state == "off"
	{
		draw_set_font(fnGuide);
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
		draw_set_color(c_white);
		scDrawText(room_width / 2, 1000, scText("title.keys"));
	}
}

if room != rmGameOver && room != rmInfoScreen
{
	if turnNumber > 0
	{
		draw_set_valign(fa_top);
		draw_set_font(fnAudioButtons2);
		scDrawText(950, 860, turnNumber);
	}
}