/// @description Load Game
if room == rmStartMenu
{
	if file_exists("save1.json")
	{
		sfx(snLoad);
		if !scLoadGame("save1.json") && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		sfx(snError);
	}
}
else
{
	if file_exists("campaign1.json")
	{
		sfx(snLoad);
		if !scLoadGame("campaign1.json") && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		sfx(snError);
	}
}