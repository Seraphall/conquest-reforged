//Ignore clicks meant for a unit or for an overlapping neighbour tile
if !scTileClickOwner() { exit; }

if obGameMaster.turnNumber == 0
{
	tileSet = false;	
}
else
{
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		var unitDistance = scHexDistance(id, obGameMaster.activePlayer.selectedUnit);
		if occupied == false && occupier == noone && obGameMaster.activePlayer.selectedUnit.moves >= 1 && obGameMaster.activePlayer.selectedUnit.moving == false
		{
			if unitDistance <= 1
			{
				occupier = obGameMaster.activePlayer.selectedUnit;
				scMove();
			}
		}
	}
}