// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scP2TileDraw()
{
	switch (obPlayer2.faction)
	{
		case "Empire":
			sprite = irandom_range(1, 2);
			if sprite == 1 { sprite_index = spGrass; }
			if sprite == 2 { sprite_index = spGrass2; }
			break;
		case "Clan":
			sprite = irandom_range(1, 2);
			if sprite == 1 { sprite_index = spDirt; }
			if sprite == 2 { sprite_index = spDirt2; }
			break;
		case "Inferno":
			sprite = irandom_range(1, 2);
			if sprite == 1 { sprite_index = spScorched; }
			if sprite == 2 { sprite_index = spScorched2; }
			break;
		case "Ziggurat":
			sprite = irandom_range(1, 2);
			if sprite == 1 { sprite_index = spSwamp; }
			if sprite == 2 { sprite_index = spSwamp2; }
			break;
		case "Faeland":
			sprite = irandom_range(1, 2);
			if sprite == 1 { sprite_index = spFaeland; }
			if sprite == 2 { sprite_index = spFaeland2; }
			break;
		case "Tower":
			sprite = irandom_range(1, 2);
			if sprite == 1 { sprite_index = spSand; }
			if sprite == 2 { sprite_index = spSand2; }
			break;
		case "Necropolis":
			sprite = irandom_range(1, 3);
			if sprite == 1 { sprite_index = spWasteland; }
			if sprite == 2 { sprite_index = spWasteland2; }
			if sprite == 3 { sprite_index = spWasteland3; }
			break;
		case "Mountain":
			sprite = irandom_range(1, 2);
			if sprite == 1 { sprite_index = spSnow; }
			if sprite == 2 { sprite_index = spSnow2; }
			break;
	}
}