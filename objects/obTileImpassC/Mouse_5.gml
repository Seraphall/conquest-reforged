/// @desc
if scTileSwapLocked() { exit; } //This tile was just made by this same click
if obGameMaster.turnNumber == 0
{
	with (scTileSwap(obTilePass)) //(instance_change is deprecated)
	{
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
}