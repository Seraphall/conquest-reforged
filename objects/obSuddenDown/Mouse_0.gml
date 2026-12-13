/// @desc
clickTime++;
if clickTime == 10 
{
	if obGameMaster.suddenTurn > 1 { obGameMaster.suddenTurn -= 1; }
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 7); }
	clickTime = 0;
}
