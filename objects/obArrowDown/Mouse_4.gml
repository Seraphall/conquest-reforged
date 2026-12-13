if obGameMaster.turnNumber == 0
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snMapDown, false, 7); }
	if room_previous(room) == rmStartMenu { room_goto(room_previous(rmGameOver)); }
	else { room_goto_previous(); }
}