/// @desc
if obGameMaster.turnNumber == 0
{
	instance_change(obTilePass, false);
	terrain = "bog";
	passable = "true";
	passSprite = irandom_range(1, 2);
	switch (passSprite)
	{
		case 1:
			sprite_index = spBog;
			break;
		case 2:
			sprite_index = spBog2;
			break;
	}
}