if scInputLocked() { exit; } //Handoff screen is up
if scTileSwapLocked() { exit; } //This tile was just made by this same click
if obGameMaster.turnNumber == 0
{
	with (scTileSwap(obTileChaosC)) //(instance_change is deprecated)
	{
		terrain = "none";
		var coin = choose(1, 2);
		if coin == 1 { passable = "true"; }
		else { passable = "false"; }
		if coin == 1 { scRandomPass(); }
		else { scRandomImpass(); }
	}
}
else { scTileMoveClick(); }