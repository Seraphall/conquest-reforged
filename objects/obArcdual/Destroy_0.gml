/// @desc H7: killing Arcdual wins the level
event_inherited();
if room == rmLevelH7
{
	obGameMaster.mission = "H8";
	scMatchEnd("P1", "objective", "H8", 30); //the banner, then the H8 briefing
}