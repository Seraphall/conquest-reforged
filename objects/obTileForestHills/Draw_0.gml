if obGameMaster.tileTheme == "none" && tileSet == false
{
	tileSet = true;
	var sprite = irandom_range(1, 9);
	switch (sprite)
	{
		case 1:
			sprite_index = spForHills;
			break;
		case 2:
			sprite_index = spForHills2;
			break;
		case 3:
			sprite_index = spForHills3;
			break;
		case 4:
			sprite_index = spForHills4;
			break;
		case 5:
			sprite_index = spForHills5;
			break;
		case 6:
			sprite_index = spForHills6;
			break;
		case 7:
			sprite_index = spForHills7;
			break;
		case 8:
			sprite_index = spForHills8;
			break;
		case 9:
			sprite_index = spForHills9;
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
			sprite_index = spForHills;
			break;
		case 2:
			sprite_index = spForHills3;
			break;
	}
}
else if obGameMaster.tileTheme == "snowy" && tileSet == false
{
	tileSet = true;
	sprite_index = spForHills4;
}
else if obGameMaster.tileTheme == "faeland" && tileSet == false
{
	tileSet = true;
	sprite_index = spForHills5;
}
else if obGameMaster.tileTheme == "desert" && tileSet == false
{
	tileSet = true;
	sprite_index = spForHills7;
}
else if obGameMaster.tileTheme == "dirt" && tileSet == false
{
	tileSet = true;
	sprite_index = spForHills6;
}
else if obGameMaster.tileTheme == "scorched" && tileSet == false
{
	tileSet = true;
	sprite_index = spForHills8;
}
else if obGameMaster.tileTheme == "wasteland" && tileSet == false
{
	tileSet = true;
	sprite_index = spForHills2;
}
else if obGameMaster.tileTheme == "swamp" && tileSet == false
{
	tileSet = true;
	sprite_index = spForHills9;
}
//if facing == 1 { image_xscale = -1; }
draw_self();

if obGameMaster.turnNumber == 0
{
	draw_sprite(spHealthIcon, 0, x - 10, y);
	draw_sprite(spAttackIcon, 0, x + 10, y);
}