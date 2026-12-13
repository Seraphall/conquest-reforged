/// @desc
if scInputLocked() { exit; } //Handoff screen is up
//If I'm not dying
if state == "idle" && target == false
{
	//If my controller isn't the active player & the active player has a unit selected
	if pController != obGameMaster.activePlayer && obGameMaster.activePlayer.selectedUnit != noone
	{
		//If the selected unit has an available attack & I'm not in the deployment zone
		if obGameMaster.activePlayer.selectedUnit.attacks >= 1 && tile != "D"
		{ 
			scAttack(obGameMaster.activePlayer.selectedUnit);
		}
	}
}