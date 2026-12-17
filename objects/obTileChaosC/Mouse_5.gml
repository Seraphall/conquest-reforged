/// @desc
if scTileSwapLocked() { exit; } //This tile was just made by this same click
if obGameMaster.turnNumber == 0
{
	with (scTileSwap(obTileImpassC)) //(instance_change is deprecated)
	{
		terrain = "none";
		passable = "false";
		scRandomImpass();
	}
}