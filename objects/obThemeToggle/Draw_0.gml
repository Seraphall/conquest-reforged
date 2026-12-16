//Set sprite based on room
if room == rmStartMenu { sprite_index = spButton; }
else { sprite_index = spButtonSmall; }

//Draw self
draw_self();

//Draw text & icon

draw_set_font(fnGame);
draw_set_valign(fa_middle);
switch (obGameMaster.lang)
{
	case "english":
		scDrawText(x - 55, y, "Theme:");
		if obGameMaster.tileTheme == "none" 
		{ 
			draw_sprite(spXSmall, 0, x, y); 
			scDrawText(x + 50, y, "None");
		}
		if obGameMaster.tileTheme == "grasslands" 
		{ 
			draw_sprite(spGrassIconSmall, 0, x, y);
			scDrawText(x + 50, y, "Grass");
		}
		if obGameMaster.tileTheme == "snowy" 
		{ 
			draw_sprite(spSnowIconSmall, 0, x, y); 
			scDrawText(x + 50, y, "Snow");
		}
		if obGameMaster.tileTheme == "faeland" 
		{ 
			draw_sprite(spFaelandIconSmall, 0, x, y); 
			scDrawText(x + 55, y, "Faeland");
		}
		if obGameMaster.tileTheme == "desert" 
		{ 
			draw_sprite(spSandIconSmall, 0, x, y); 
			scDrawText(x + 50, y, "Sand");
		}
		if obGameMaster.tileTheme == "dirt" 
		{ 
			draw_sprite(spDirtIconSmall, 0, x, y); 
			scDrawText(x + 50, y, "Dirt");
		}
		if obGameMaster.tileTheme == "scorched" 
		{
			draw_sprite(spScorchedIconSmall, 0, x, y); 
			scDrawText(x + 60, y, "Scorched");
		}
		if obGameMaster.tileTheme == "wasteland" 
		{ 
			draw_sprite(spWastelandIconSmall, 0, x, y);
			scDrawText(x + 55, y, "Wastes");
		}
		if obGameMaster.tileTheme == "swamp" 
		{ 
			draw_sprite(spSwampIconSmall, 0, x, y); 
			scDrawText(x + 55, y, "Swamp");
		}
		break;
	case "brazilian":
		scDrawText(x - 55, y, "Tema:");
		if obGameMaster.tileTheme == "none" 
		{ 
			draw_sprite(spXSmall, 0, x, y); 
			scDrawText(x + 60, y, "Nenhum");
		}
		if obGameMaster.tileTheme == "grasslands" 
		{ 
			draw_sprite(spGrassIconSmall, 0, x, y);
			scDrawText(x + 50, y, "Grama");
		}
		if obGameMaster.tileTheme == "snowy" 
		{ 
			draw_sprite(spSnowIconSmall, 0, x, y); 
			scDrawText(x + 40, y, "Neve");
		}
		if obGameMaster.tileTheme == "faeland" 
		{ 
			draw_sprite(spFaelandIconSmall, 0, x, y); 
			scDrawText(x + 75, y, "Terra Fadas");
		}
		if obGameMaster.tileTheme == "desert" 
		{ 
			draw_sprite(spSandIconSmall, 0, x, y); 
			scDrawText(x + 50, y, "Areia");
		}
		if obGameMaster.tileTheme == "dirt" 
		{ 
			draw_sprite(spDirtIconSmall, 0, x, y); 
			scDrawText(x + 55, y, "Poeira");
		}
		if obGameMaster.tileTheme == "scorched" 
		{
			draw_sprite(spScorchedIconSmall, 0, x, y); 
			scDrawText(x + 70, y, "Queimado");
		}
		if obGameMaster.tileTheme == "wasteland" 
		{ 
			draw_sprite(spWastelandIconSmall, 0, x, y);
			scDrawText(x + 45, y, "Lixo");
		}
		if obGameMaster.tileTheme == "swamp" 
		{ 
			draw_sprite(spSwampIconSmall, 0, x, y); 
			scDrawText(x + 60, y, "Pântano");
		}
		break;
}
