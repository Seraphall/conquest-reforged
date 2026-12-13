draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
switch (obGameMaster.lang)
{
	case "english":
		if obGameMaster.commanderOn == false 
		{ 
			draw_sprite_ext(spCommanderUpG, 0, x, y - 65, 2, 2, 0, c_white, 1);
			draw_text(x, y, "No"); 
		}
		else 
		{ 
			draw_sprite_ext(spCommanderUp, 0, x, y - 65, 2, 2, 0, c_white, 1);
			draw_text(x, y, "Yes"); 
		}
		break;
	case "brazilian":
		if obGameMaster.commanderOn == false 
		{ 
			draw_sprite_ext(spCommanderUpG, 0, x, y - 65, 2, 2, 0, c_white, 1);
			draw_text(x, y, "Não"); 
		}
		else 
		{ 
			draw_sprite_ext(spCommanderUp, 0, x, y - 65, 2, 2, 0, c_white, 1);
			draw_text(x, y, "Sim"); 
		}
		break;
}
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		draw_text(x, y + 50, "Commander");
		break;
	case "brazilian":
		draw_text(x, y + 50, "Comandante");
		break;	
}
draw_set_color(c_white);
draw_set_valign(fa_top);



