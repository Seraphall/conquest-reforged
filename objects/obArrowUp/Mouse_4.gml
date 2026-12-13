if obGameMaster.turnNumber == 0
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snMapUp, false, 7); }
	if room_next(room) == rmGameOver { room_goto(room_next(rmStartMenu)); }
	else { room_goto_next(); }
}