/// @desc H5: killing Voranthos wins the level
event_inherited();
if room == rmLevelH5
{
	obGameMaster.mission = "H6";
	scMatchEnd("P1", "objective", "gameover", 30); //(H6 isn't built yet: the game over screen for now)
}