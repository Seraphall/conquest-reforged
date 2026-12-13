// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scBaseAttackP2(){
	attackerDist = distance_to_object(obGameMaster.activePlayer.selectedUnit)
	if obGameMaster.activePlayer.selectedUnit.ranged == false
	{
		if attackerDist <= 45
		{
			if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snBaseHit, false, 0); }
			obGameMaster.activePlayer.selectedUnit.attacks -= 1;
			obGameMaster.activePlayer.selectedUnit.image_index = 0;
			obGameMaster.activePlayer.selectedUnit.state = "attacking";
			obGameMaster.activePlayer.selectedUnit.alarm[5] = 30;
			if obGameMaster.activePlayer.selectedUnit.AV > 1
			{ 
				switch (obGameMaster.activePlayer.selectedUnit.Tier)
				{
					case 1:
						if obGameMaster.activePlayer.selectedUnit.upTrig == false
						{
							HV -= irandom_range(1, obGameMaster.activePlayer.selectedUnit.AV);
						}
						else
						{
							HV -= irandom_range(2, obGameMaster.activePlayer.selectedUnit.AV);	
						}
						break;
					case 2:
						if obGameMaster.activePlayer.selectedUnit.upTrig == false
						{
							HV -= irandom_range(2, obGameMaster.activePlayer.selectedUnit.AV);
						}
						else
						{
							HV -= irandom_range(3, obGameMaster.activePlayer.selectedUnit.AV);	
						}
						break;
					case 3:
						if  obGameMaster.activePlayer.selectedUnit.upTrig == false
						{
							HV -= irandom_range(3, obGameMaster.activePlayer.selectedUnit.AV);
						}
						else
						{
							HV -= irandom_range(4, obGameMaster.activePlayer.selectedUnit.AV);	
						}
						break;
				}
			}
			else { HV -= obGameMaster.activePlayer.selectedUnit.AV; }
		}
	}
	else
	{
		if attackerDist > 45 && attackerDist <= 110 //&& obGameMaster.activePlayer.selectedUnit.x < 1050
		{
			if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snBaseHit, false, 0); }
			if !steam_get_achievement("SHOT_THROUGH_THE_BASE") steam_set_achievement("SHOT_THROUGH_THE_BASE");
			obGameMaster.activePlayer.selectedUnit.attacks -= 1;
			obGameMaster.activePlayer.selectedUnit.moves -= 1;
			obGameMaster.activePlayer.selectedUnit.image_index = 0;
			obGameMaster.activePlayer.selectedUnit.state = "attacking";
			obGameMaster.activePlayer.selectedUnit.alarm[5] = 30;
			if obGameMaster.activePlayer.selectedUnit.AV > 1
			{ 
				switch (obGameMaster.activePlayer.selectedUnit.Tier)
				{
					case 1:
						HV -= irandom_range(1, obGameMaster.activePlayer.selectedUnit.AV);
						break;
					case 2:
						HV -= irandom_range(2, obGameMaster.activePlayer.selectedUnit.AV);
						break;
					case 3:
						HV -= irandom_range(3, obGameMaster.activePlayer.selectedUnit.AV);
						break;
				}
			}
			else { HV -= obGameMaster.activePlayer.selectedUnit.AV; }
		}
	}
}