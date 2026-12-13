/// @desc
if obGameMaster.info < 4 && room != rmOptions
{
	sfx(snTurnPage, 0);
	obGameMaster.info++;
}
else if room == rmOptions 
{
	sfx(snTurnPage, 0);
	room_goto_next(); 
}









