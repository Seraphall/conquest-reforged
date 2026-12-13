/// @description Load Game
if scMenuLocked() { exit; } //Online: waiting on the other player
//Not during an online game: the other player's game wouldn't load it
if obGameMaster.localPlayer != noone { exit; }
if room == rmStartMenu
{
	if file_exists("save4.json")
	{
		sfx(snLoad);
		if !scLoadGame("save4.json") && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		sfx(snError);
	}
}
else
{
	if file_exists("campaign4.json")
	{
		sfx(snLoad);
		if !scLoadGame("campaign4.json") && obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	}
	else
	{
		sfx(snError);
	}
}