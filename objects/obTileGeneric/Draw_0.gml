if obGameMaster.tileTheme == "none" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 17);
	switch (sprite)
	{
		case 1:
			sprite_index = spGrass;
			break;
		case 2:
			sprite_index = spGrass2;
			break;
		case 3:
			sprite_index = spScorched;
			break;
		case 4:
			sprite_index = spScorched2;
			break;
		case 5:
			sprite_index = spWasteland;
			break;
		case 6:
			sprite_index = spWasteland2;
			break;
		case 7:
			sprite_index = spDirt;
			break;
		case 8:
			sprite_index = spDirt2;
			break;
		case 9:
			sprite_index = spSand;
			break;
		case 10:
			sprite_index = spSand2;
			break;
		case 11:
			sprite_index = spFaeland;
			break;
		case 12:
			sprite_index = spFaeland2;
			break;
		case 13:
			sprite_index = spSwamp;
			break;
		case 14:
			sprite_index = spSwamp2;
			break;
		case 15:
			sprite_index = spSnow;
			break;
		case 16:
			sprite_index = spSnow2;
			break;
		case 17:
			sprite_index = spWasteland3;
			break;
	}
}
else if obGameMaster.tileTheme == "grasslands" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spGrass;
			break;
		case 2:
			sprite_index = spGrass2;
			break;
	}
}
else if obGameMaster.tileTheme == "snowy" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spSnow;
			break;
		case 2:
			sprite_index = spSnow2;
			break;
	}
}
else if obGameMaster.tileTheme == "faeland" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spFaeland;
			break;
		case 2:
			sprite_index = spFaeland2;
			break;
	}
}
else if obGameMaster.tileTheme == "desert" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spSand;
			break;
		case 2:
			sprite_index = spSand2;
			break;
	}
}
else if obGameMaster.tileTheme == "dirt" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spDirt;
			break;
		case 2:
			sprite_index = spDirt2;
			break;
	}
}
else if obGameMaster.tileTheme == "scorched" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spScorched;
			break;
		case 2:
			sprite_index = spScorched2;
			break;
	}
}
else if obGameMaster.tileTheme == "wasteland" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 3);
	switch (sprite)
	{
		case 1:
			sprite_index = spWasteland;
			break;
		case 2:
			sprite_index = spWasteland2;
			break;
		case 3:
			sprite_index = spWasteland3;
			break;
	}
}
else if obGameMaster.tileTheme == "swamp" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spSwamp;
			break;
		case 2:
			sprite_index = spSwamp2;
			break;
	}
}
//if facing == 1 { image_xscale = -1; }
draw_self();