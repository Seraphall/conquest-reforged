/// @description Load Game
if scMenuLocked() { exit; } //Online: waiting on the other player
//Online: only the host, while setting up (the save is then sent to the guest)
if !scNetCanLoad() { exit; }
if room == rmStartMenu
{
	if file_exists(scMpLoadFile(3))
	{
		sfx(snLoad);
		if !scLoadGame(scMpLoadFile(3)) && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		sfx(snError);
	}
}
else
{
	if file_exists("campaign3.json")
	{
		sfx(snLoad);
		if !scLoadGame("campaign3.json") && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		sfx(snError);
	}
}