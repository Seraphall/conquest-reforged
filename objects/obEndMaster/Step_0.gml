/// @desc Achievements
if obGameMaster.gameType == "MP"
{
	if winner == "P1"
	{
		scAchieve("THATS_OFFENSIVE", obPlayer1);
	}
	else if winner == "P2"
	{
		scAchieve("SO_DEFENSIVE", obPlayer2);
	}
}