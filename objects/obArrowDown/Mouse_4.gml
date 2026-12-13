if obGameMaster.turnNumber == 0
{
	sfx(snMapDown);
	if room_previous(room) == rmStartMenu { room_goto(room_previous(rmGameOver)); }
	else { room_goto_previous(); }
}