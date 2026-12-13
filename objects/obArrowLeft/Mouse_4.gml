/// @desc Go Back
if room == rmInfoScreen
{
	if obGameMaster.info > 1 
	{ 
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
		obGameMaster.info--; 
	}
}

if room == rmOptions
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snCloseScroll, false, 0); }
	obInfo.toggle = true;
	room_goto(rmStartMenu);	
}

if room == rmCredits
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
	room_goto(rmOptions);	
}
