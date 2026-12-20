/// @desc H8: killing Gorg wins the level
event_inherited();
if room == rmLevelH8
{
	obGameMaster.mission = "H9";
	scMatchEnd("P1", "objective", "H9", 30); //the banner, then the H9 briefing
}