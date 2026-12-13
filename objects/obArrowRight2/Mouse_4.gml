/// @desc
if obGameMaster.info == 1
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
	obGameMaster.info = 3;
}
else if obGameMaster.info == 2
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
	obGameMaster.info = 4;	
}









