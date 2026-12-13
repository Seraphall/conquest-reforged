if obGameMaster.turnNumber == 0
{
	sfx(snMapUp);
	if room_next(room) == rmGameOver { room_goto(room_next(rmStartMenu)); }
	else { room_goto_next(); }
}