draw_self();
draw_set_font(fnAudioButtons);
draw_set_valign(fa_middle);
switch (obGameMaster.lang)
{
	case "english":
		if obGameMaster.upgradesOn == false 
		{ 
			draw_sprite_ext(spArrowUpSmol, 1, x, y - 65, 2, 2, 0, c_white, 1);
			scDrawText(x, y, "No"); 
		}
		else 
		{ 
			draw_sprite_ext(spArrowUpSmol, 0, x, y - 65, 2, 2, 0, c_white, 1);
			scDrawText(x, y, "Yes"); 
		}
		break;
	case "brazilian":
		if obGameMaster.upgradesOn == false 
		{ 
			draw_sprite_ext(spArrowUpSmol, 1, x, y - 65, 2, 2, 0, c_white, 1);
			scDrawText(x, y, "Não"); 
		}
		else 
		{ 
			draw_sprite_ext(spArrowUpSmol, 0, x, y - 65, 2, 2, 0, c_white, 1);
			scDrawText(x, y, "Sim"); 
		}
		break;
}
draw_set_color(c_black);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x, y + 50, "Upgrades");
		break;
	case "brazilian":
		scDrawText(x, y + 50, "Aprimoramentos");
		break;	
}
draw_set_color(c_white);
draw_set_valign(fa_top);



