// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scHealNPC(healerTier, unit){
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
	var healerDist = distance_to_object(unit);
	if healerDist <= 55 && BHV != MHV && unit.healCount > 0 && unit.attacks > 0 && unit.tile != "D"
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snHeal, false, 7); }
		unit.attacks -= 1;
		unit.healCount--;
		unit.state = "attacking";
		unit.image_index = 0;
		unit.alarm[5] = 30;
		heal = healVal;
		target = true;
		alarm[7] = 60;
		alarm[8] = 30;
	}
}