/// @desc H7: killing Arcdual wins the level
event_inherited();
if room == rmLevelH7
{
	scMatchEnd("P1", "objective", "gameover", 30); //the banner, then the game over screen (no H8 yet)
}