if obGameMaster.turnNumber == 0 { sprite = irandom_range(1, 2); }
else
{
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		var unitDistance = distance_to_object(obGameMaster.activePlayer.selectedUnit);
		if occupied == false && occupier == noone && obGameMaster.activePlayer.selectedUnit.moves >= 1 && obGameMaster.activePlayer.selectedUnit.moving == false
		{
			if unitDistance <= 45
			{
				occupier = obGameMaster.activePlayer.selectedUnit;
				scMove();
			}
		}
	}
}