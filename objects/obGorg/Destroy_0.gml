/// @desc H8: killing Gorg wins the level
event_inherited();
if room == rmLevelH8
{
	scMatchEnd("P1", "objective", "gameover", 30); //the banner, then the game over screen (no H9 yet)
}