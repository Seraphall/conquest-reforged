// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scHeal(healerTier){
	var healVal = 0;
	switch (healerTier)
	{
		case 1:
			healVal = 1
		break;
		
		case 2:
			healVal = irandom_range(1, 2);
		break;
		
		case 3:
			healVal = irandom_range(2, 3);
		break;
	}
	var healerDist = distance_to_object(obGameMaster.activePlayer.selectedUnit);
	if healerDist <= 55 && BHV != MHV && obGameMaster.activePlayer.selectedUnit.healCount > 0 && obGameMaster.activePlayer.selectedUnit.tile != "D"
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snHeal, false, 7); }
		obGameMaster.activePlayer.selectedUnit.attacks -= 1;
		obGameMaster.activePlayer.selectedUnit.healCount--;
		obGameMaster.activePlayer.selectedUnit.state = "attacking";
		obGameMaster.activePlayer.selectedUnit.image_index = 0;
		obGameMaster.activePlayer.selectedUnit.alarm[5] = 30;
		heal = healVal;
		target = true;
		alarm[7] = 60;
		alarm[8] = 30;
	}
	else { scUnitSelect(); }
}