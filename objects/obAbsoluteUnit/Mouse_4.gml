//If I'm not dying
if state == "idle" && target == false
{
	//If my controller is the active player & they already have a unit selected
	if pController == obGameMaster.activePlayer && obGameMaster.activePlayer.selectedUnit != noone
	{ 
		//If I'm the selected unit...
		if obGameMaster.activePlayer.selectedUnit == self
		{
			//...and I can energize
			if obGameMaster.activePlayer.enAv < obGameMaster.activePlayer.enMa && energize == true && attacks >= 1 && moves >= 1 && tile != "D"
			{
				//Energize
				if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snEnergize, false, 7); }
				attacks--;
				moves--;
				obGameMaster.activePlayer.enAv++;
			}
		}
		else
		{
			//If the selected unit is a healer & I'm not in the deployment zone
			if obGameMaster.activePlayer.selectedUnit.healer == true && tile != "D"
			{
				//Reduce the selected unit's attacks by 1 and heal me, else select me
				if obGameMaster.activePlayer.selectedUnit.attacks >= 1 { scHeal(obGameMaster.activePlayer.selectedUnit.Tier); }
				else { scUnitSelect(); }
			}
			//If not, select me
			else { scUnitSelect(); }
		}
	}
	//If my controller is the active player & they don't have a unit selected already
	else if pController == obGameMaster.activePlayer 
	{ 
		//Select me
		scUnitSelect();
	}
	//If my controller isn't the active player & the active player has a unit selected
	else if pController != obGameMaster.activePlayer && obGameMaster.activePlayer.selectedUnit != noone
	{
		//If the selected unit has an available attack & I'm not in the deployment zone
		if obGameMaster.activePlayer.selectedUnit.attacks >= 1 && tile != "D"
		{ 
			scAttack(obGameMaster.activePlayer.selectedUnit);
		}
	}
}