/// @desc Go Back
if obGameMaster.info == 3
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
	obGameMaster.info = 1; 
}
else if obGameMaster.info == 4
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snTurnPage, false, 0); }
	obGameMaster.info = 2; 
}