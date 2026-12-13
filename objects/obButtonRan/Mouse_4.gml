if scMenuLocked() { exit; } //Online: waiting on the other player
sfx(snFactionSelect);
scRandomFaction(obGameMaster.activePlayer);
if obGameMaster.activePlayer == obPlayer1
{ 
	with(obJukebox) { scPlayerTheme(obPlayer1); }
	if scAiPicksDefender() { exit; } //vs AI: the bot picks the Defender
	obGameMaster.activePlayer = obPlayer2;
}
else if obGameMaster.activePlayer == obPlayer2
{
	if scNetGuestPicked() { exit; } //Online guest: the host takes it from here
	with(obJukebox) { scPlayerTheme(obPlayer2); }
	scJukeboxTrack(snMapSelect);
	obGameMaster.activePlayer = obPlayer1;
	scMenuUi("game", "game");
	room_goto(rmAroundTheMountain);
}

