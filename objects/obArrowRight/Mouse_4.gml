/// @desc
if obGameMaster.info < 4 && room != rmOptions
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
	obGameMaster.info++;
}
else if room == rmOptions 
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
	room_goto_next(); 
}









