//Ignore clicks meant for a unit or for an overlapping neighbour tile
if !scTileClickOwner() { exit; }

if obGameMaster.turnNumber == 0
{
	tileSet = false;	
}
else { scTileMoveClick(); }