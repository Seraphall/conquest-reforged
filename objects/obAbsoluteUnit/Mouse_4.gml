if scInputLocked() { exit; } //Handoff screen is up
//If I'm not dying
if state == "idle" && target == false
{
	var _ap = obGameMaster.activePlayer;
	var _seat = scSeat(_ap);
	//If my controller is the active player & they already have a unit selected
	if pController == _ap && _ap.selectedUnit != noone
	{ 
		//If I'm the selected unit, try to energize
		if _ap.selectedUnit == self
		{
			scCommand({ type: "energize", seat: _seat, unit: uid });
		}
		else
		{
			//If the selected unit is a healer & I'm not in the deployment zone
			if _ap.selectedUnit.healer == true && tile != "D"
			{
				//Heal me if it can, else select me
				if !scCommand({ type: "heal", seat: _seat, unit: _ap.selectedUnit.uid, target: uid }) { scUnitSelect(); }
			}
			//If not, select me
			else { scUnitSelect(); }
		}
	}
	//If my controller is the active player & they don't have a unit selected already
	else if pController == _ap 
	{ 
		//Select me
		scUnitSelect();
	}
	//If my controller isn't the active player & the active player has a unit selected: attack me
	else if _ap.selectedUnit != noone
	{
		scCommand({ type: "attack", seat: _seat, unit: _ap.selectedUnit.uid, target: uid });
	}
}