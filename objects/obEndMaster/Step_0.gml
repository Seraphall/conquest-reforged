/// @desc Achievements
if obGameMaster.gameType == "MP"
{
	if winner == "P1"
	{
		if !steam_get_achievement("THATS_OFFENSIVE") steam_set_achievement("THATS_OFFENSIVE");
	}
	else if winner == "P2"
	{
		if !steam_get_achievement("SO_DEFENSIVE") steam_set_achievement("SO_DEFENSIVE");
	}
}