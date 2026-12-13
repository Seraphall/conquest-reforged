if obGameMaster.tileTheme == "none" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 18);
	switch (sprite)
	{
		case 1:
			sprite_index = spForest;
			break;
		case 2:
			sprite_index = spForest2;
			break;
		case 3:
			sprite_index = spForest3;
			break;
		case 4:
			sprite_index = spForest4;
			break;
		case 5:
			sprite_index = spForest5;
			break;
		case 6:
			sprite_index = spForest6;
			break;
		case 7:
			sprite_index = spForest7;
			break;
		case 8:
			sprite_index = spForest8;
			break;
		case 9:
			sprite_index = spForest9;
			break;
		case 10:
			sprite_index = spForest10;
			break;
		case 11:
			sprite_index = spForest11;
			break;
		case 12:
			sprite_index = spForest12;
			break;
		case 13:
			sprite_index = spForest13;
			break;
		case 14:
			sprite_index = spForest14;
			break;
		case 15:
			sprite_index = spForest15;
			break;
		case 16:
			sprite_index = spForest16;
			break;
		case 17:
			sprite_index = spForest17;
			break;
		case 18:
			sprite_index = spForest18;
			break;
	}
}
else if obGameMaster.tileTheme == "grasslands" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 6);
	switch (sprite)
	{
		case 1:
			sprite_index = spForest;
			break;
		case 2:
			sprite_index = spForest2;
			break;
		case 3:
			sprite_index = spForest6;
			break;
		case 4:
			sprite_index = spForest7;
			break;
		case 5:
			sprite_index = spForest9;
			break;
		case 6:
			sprite_index = spForest10;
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
			sprite_index = spForest3;
			break;
		case 2:
			sprite_index = spForest14;
			break;
	}
}
else if obGameMaster.tileTheme == "faeland" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 3);
	switch (sprite)
	{
		case 1:
			sprite_index = spForest4;
			break;
		case 2:
			sprite_index = spForest5;
			break;
		case 3:
			sprite_index = spForest8;
			break;
	}
}
else if obGameMaster.tileTheme == "desert" && tileSet == false
{
	tileSet = true;
	sprite_index = spForest13;
}
else if obGameMaster.tileTheme == "dirt" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spForest11;
			break;
		case 2:
			sprite_index = spForest12;
			break;
	}
}
else if obGameMaster.tileTheme == "scorched" && tileSet == false
{
	tileSet = true;
	sprite_index = spForest15;
}
else if obGameMaster.tileTheme == "wasteland" && tileSet == false
{
	tileSet = true;
	sprite_index = spForest16;
}
else if obGameMaster.tileTheme == "swamp" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spForest17;
			break;
		case 2:
			sprite_index = spForest18;
			break;
	}
}
//if facing == 1 { image_xscale = -1; }
draw_self();

if obGameMaster.turnNumber == 0
{
	draw_sprite(spHealthIcon, 0, x, y);
}