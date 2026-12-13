/// @description Display the Winner
if room == rmGameOver
{
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	switch (obGameMaster.lang)
	{
		case "english":
			if winner == "P1" { draw_sprite(spAttackerVictory, 0, room_width/2, room_height/2); }
			else if winner == "P2" 
			{ 
				if obGameMaster.gameType == "MP" { draw_sprite(spDefenderVictory, 0, room_width/2, room_height/2); }
				else { draw_sprite(GameOver, 0, room_width/2, room_height/2); }
			}
			else if winner == "none" { draw_sprite(spDraw, 0, room_width/2, room_height/2); }
		break;
		
		case "brazilian":
			if winner == "P1" { draw_sprite(spAttackerVictoryBrazil, 0, room_width/2, room_height/2); }
			else if winner == "P2" 
			{ 
				if obGameMaster.gameType == "MP" { draw_sprite(spDefenderVictoryBrazil, 0, room_width/2, room_height/2); }
				else { draw_sprite(GameOver, 0, room_width/2, room_height/2); }
			}
			else if winner == "none" { draw_sprite(spDrawBrazil, 0, room_width/2, room_height/2); }
		break;
	}
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}
