if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snFactionSelect, false, 7); }
switch (obGameMaster.mission)
{
	case "H1":
		obGameMaster.alarm[0] = 1;
		room_goto(rmLevelH1);
	break;
		
	case "H2":
		obGameMaster.alarm[0] = 1;
		room_goto(rmLevelH2);
	break;
	
	case "H3":
		obGameMaster.alarm[0] = 1;
		room_goto(rmLevelH3);
	break;
	
	case "H4":
		obGameMaster.alarm[0] = 1;
		room_goto(rmLevelH4);
	break;
}