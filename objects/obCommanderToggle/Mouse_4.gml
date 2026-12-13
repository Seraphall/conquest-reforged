/// @desc
if obGameMaster.commanderOn == false
{
	obGameMaster.commanderOn = true;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }
}
else
{
	obGameMaster.commanderOn = false;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }	
}