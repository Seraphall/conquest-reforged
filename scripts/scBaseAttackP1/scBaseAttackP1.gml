// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scBaseAttackP1(unit){
	attackerDist = distance_to_object(unit)
	if unit.ranged == false
	{
		if attackerDist <= 45
		{
			if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snBaseHit, false, 0); }
			unit.attacks -= 1;
			unit.image_index = 0;
			unit.state = "attacking";
			unit.alarm[5] = 30;
			if unit.AV > 1 
			{ 
				switch (unit.Tier)
				{
					case 1:
						if unit.upTrig == false
						{
							HV -= irandom_range(1, unit.AV);
						}
						else
						{
							HV -= irandom_range(2, unit.AV);	
						}
						break;
					case 2:
						if unit.upTrig == false
						{
							HV -= irandom_range(2, unit.AV);
						}
						else
						{
							HV -= irandom_range(3, unit.AV);	
						}
						break;
					case 3:
						if  unit.upTrig == false
						{
							HV -= irandom_range(3, unit.AV);
						}
						else
						{
							HV -= irandom_range(4, unit.AV);	
						}
						break;
				}
			}
			else { HV -= unit.AV; }
		}
	}
	else
	{
		if attackerDist > 45 && attackerDist <= 110 //&& unit.x > 850
		{
			if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snBaseHit, false, 0); }
			if !steam_get_achievement("SHOT_THROUGH_THE_BASE") steam_set_achievement("SHOT_THROUGH_THE_BASE");
			unit.attacks -= 1;
			unit.moves -= 1;
			unit.image_index = 0;
			unit.state = "attacking";
			unit.alarm[5] = 30;
			if unit.AV > 1
			{ 
				switch (unit.Tier)
				{
					case 1:
						HV -= irandom_range(1, unit.AV);
						break;
					case 2:
						HV -= irandom_range(2, unit.AV);
						break;
					case 3:
						HV -= irandom_range(3, unit.AV);
						break;
				}
			}
			else { HV -= unit.AV; }
		}
	}
}