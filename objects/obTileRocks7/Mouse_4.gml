if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0
{
	scRandomImpass();
}
else
{
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		var unitDistance = scHexDistance(id, obGameMaster.activePlayer.selectedUnit);
		if obGameMaster.activePlayer.selectedUnit.flying == true
		{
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
}