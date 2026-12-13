if obGameMaster.tileTheme == "none" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 13);
	switch (sprite)
	{
		case 1:
			sprite_index = spHills;
			break;
		case 2:
			sprite_index = spHills2;
			break;
		case 3:
			sprite_index = spHills3;
			break;
		case 4:
			sprite_index = spHills4;
			break;
		case 5:
			sprite_index = spHills5;
			break;
		case 6:
			sprite_index = spHills6;
			break;
		case 7:
			sprite_index = spHills7;
			break;
		case 8:
			sprite_index = spHills8;
			break;
		case 9:
			sprite_index = spHills9;
			break;
		case 10:
			sprite_index = spHills10;
			break;
		case 11:
			sprite_index = spHills11;
			break;
		case 12:
			sprite_index = spHills12;
			break;
		case 13:
			sprite_index = spHills13;
			break;
	}
}
else if obGameMaster.tileTheme == "grasslands" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 3);
	switch (sprite)
	{
		case 1:
			sprite_index = spHills;
			break;
		case 2:
			sprite_index = spHills2;
			break;
		case 3:
			sprite_index = spHills6;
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
			sprite_index = spHills3;
			break;
		case 2:
			sprite_index = spHills7;
			break;
	}
}
else if obGameMaster.tileTheme == "faeland" && tileSet == false
{
	tileSet = true;
	sprite_index = spHills8;
}
else if obGameMaster.tileTheme == "desert" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spHills4;
			break;
		case 2:
			sprite_index = spHills9;
			break;
	}
}
else if obGameMaster.tileTheme == "dirt" && tileSet == false
{
	tileSet = true;
	sprite_index = spHills10;
}
else if obGameMaster.tileTheme == "scorched" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 2);
	switch (sprite)
	{
		case 1:
			sprite_index = spHills11;
			break;
		case 2:
			sprite_index = spHills12;
			break;
	}
}
else if obGameMaster.tileTheme == "wasteland" && tileSet == false
{
	tileSet = true;
	sprite_index = spHills5;
}
else if obGameMaster.tileTheme == "swamp" && tileSet == false
{
	tileSet = true;
	sprite_index = spHills13;
}
//if facing == 1 { image_xscale = -1; }
draw_self();

if obGameMaster.turnNumber == 0
{
	draw_sprite(spAttackIcon, 0, x, y);
}