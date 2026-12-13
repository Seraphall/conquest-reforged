if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snFactionSelect, false, 7); }
scRandomFaction(obGameMaster.activePlayer);
if obGameMaster.activePlayer == obPlayer1
{ 
	with(obJukebox) { scP1Theme(obPlayer1.faction); }
	obGameMaster.activePlayer = obPlayer2;
}
else if obGameMaster.activePlayer == obPlayer2
{
	with(obJukebox) { scP2Theme(obPlayer2.faction); }
	obInfo.roomType = "game";
	audio_stop_sound(obJukebox.currentTrack);
	obJukebox.currentTrack = snMapSelect;
	obGameMaster.activePlayer = obPlayer1;
	obAudioMaster.placement = "game";
	room_goto(rmAroundTheMountain);
}

