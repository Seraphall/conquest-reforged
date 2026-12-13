/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.bgmVol > 0 { obGameMaster.bgmVol += 0.1; }
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }
	clickTime = 0;
}
