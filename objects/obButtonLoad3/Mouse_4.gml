/// @description Load Game
if room == rmStartMenu
{
	if file_exists("save3.json")
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snLoad, false, 7); }
		if !scLoadGame("save3.json") && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snError, false, 7); }
	}
}
else
{
	if file_exists("campaign3.json")
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snLoad, false, 7); }
		if !scLoadGame("campaign3.json") && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snError, false, 7); }
	}
}