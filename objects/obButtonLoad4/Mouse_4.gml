/// @description Load Game
if room == rmStartMenu
{
	if file_exists("Save4")
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snLoad, false, 7); }
		game_load("Save4");
	}
	else
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snError, false, 7); }
	}
}
else
{
	if file_exists("Campaign4")
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snLoad, false, 7); }
		game_load("Campaign4");
	}
	else
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter,snError, false, 7); }
	}
}