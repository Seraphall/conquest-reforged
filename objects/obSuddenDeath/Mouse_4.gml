/// @desc
if suddenToggle == false
{
	suddenToggle = true;
	obGameMaster.suddenDeath = true;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }
}
else
{
	suddenToggle = false;
	obGameMaster.suddenDeath = false;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }	
}