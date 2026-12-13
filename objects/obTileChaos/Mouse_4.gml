if scInputLocked() { exit; } //Handoff screen is up
if obGameMaster.turnNumber == 0
{
	var coin = choose(1, 2);
	if coin == 1 { passable = "true"; }
	else { passable = "false"; }
	if coin == 1 { scRandomPass(); }
	else { scRandomImpass(); }	
}
else
{
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		var unitDistance = scHexDistance(id, obGameMaster.activePlayer.selectedUnit);
		if passable == true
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
		else if passable == false && obGameMaster.activePlayer.selectedUnit.flying == true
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