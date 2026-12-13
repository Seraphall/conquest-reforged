if obGameMaster.turnNumber == 0
{
	sfx(snFight);
	obJukebox.gameStart = true;
	audio_stop_sound(obJukebox.currentTrack);
	audio_play_sound_on(global.BgmEmitter, obJukebox.p1theme, true, 7);
	if obJukebox.p1theme != obJukebox.p2theme 
	{ 
		audio_play_sound_on(global.BgmEmitter, obJukebox.p2theme, true, 7);
		audio_sound_gain(obJukebox.p2theme, 0, 0);
	}
	obGameMaster.alarm[0] = 6;
}