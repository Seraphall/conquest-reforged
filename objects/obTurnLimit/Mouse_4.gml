/// @desc
if turnsLimited == false
{
	turnsLimited = true;
	obGameMaster.limitTurns = true;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }
}
else
{
	turnsLimited = false;
	obGameMaster.limitTurns = false;
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snButtonClick, false, 0); }	
}