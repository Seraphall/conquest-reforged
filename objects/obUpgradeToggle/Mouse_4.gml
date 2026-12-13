/// @desc
if obGameMaster.upgradesOn == false
{
	obGameMaster.upgradesOn = true;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }
}
else
{
	obGameMaster.upgradesOn = false;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }	
}