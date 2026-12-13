if obGameMaster.tileTheme == "none" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 16);
	switch (sprite)
	{
		case 1:
			sprite_index = spMud;
			break;
		case 2:
			sprite_index = spMud2;
			break;
		case 3:
			sprite_index = spMud3;
			break;
		case 4:
			sprite_index = spMud4;
			break;
		case 5:
			sprite_index = spMud5;
			break;
		case 6:
			sprite_index = spMud6;
			break;
		case 7:
			sprite_index = spMud7;
			break;
		case 8:
			sprite_index = spMud8;
			break;
		case 9:
			sprite_index = spMud9;
			break;
		case 10:
			sprite_index = spMud10;
			break;
		case 11:
			sprite_index = spMud11;
			break;
		case 12:
			sprite_index = spMud12;
			break;
		case 13:
			sprite_index = spMud13;
			break;
		case 14:
			sprite_index = spMud14;
			break;
		case 15:
			sprite_index = spMud15;
			break;
		case 16:
			sprite_index = spMud16;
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
			sprite_index = spMud3;
			break;
		case 2:
			sprite_index = spMud4;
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
			sprite_index = spMud7;
			break;
		case 2:
			sprite_index = spMud8;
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
			sprite_index = spMud5;
			break;
		case 2:
			sprite_index = spMud6;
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
			sprite_index = spMud9;
			break;
		case 2:
			sprite_index = spMud10;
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
			sprite_index = spMud;
			break;
		case 2:
			sprite_index = spMud2;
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
			sprite_index = spMud11;
			break;
		case 2:
			sprite_index = spMud12;
			break;
	}
}
else if obGameMaster.tileTheme == "wasteland" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spMud13;
			break;
		case 2:
			sprite_index = spMud14;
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
			sprite_index = spMud15;
			break;
		case 2:
			sprite_index = spMud16;
			break;
	}
}
//if facing == 1 { image_xscale = -1; }
draw_self();

if obGameMaster.turnNumber == 0
{
	draw_sprite(spAttackIconG, 0, x, y);
}