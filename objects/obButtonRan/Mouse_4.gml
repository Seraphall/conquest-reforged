if scMenuLocked() { exit; } //Online: waiting on the other player
sfx(snFactionSelect);
scRandomFaction(obGameMaster.activePlayer);
if obGameMaster.activePlayer == obPlayer1
{ 
	with(obJukebox) { scPlayerTheme(obPlayer1); }
	obGameMaster.activePlayer = obPlayer2;
}
else if obGameMaster.activePlayer == obPlayer2
{
	if scNetGuestPicked() { exit; } //Online guest: the host takes it from here
	with(obJukebox) { scPlayerTheme(obPlayer2); }
	obInfo.roomType = "game";
	audio_stop_sound(obJukebox.currentTrack);
	obJukebox.currentTrack = snMapSelect;
	obGameMaster.activePlayer = obPlayer1;
	obAudioMaster.placement = "game";
	room_goto(rmAroundTheMountain);
}

