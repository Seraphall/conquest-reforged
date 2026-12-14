/// @desc H5: killing Voranthos wins the level
event_inherited();
if room == rmLevelH5
{
	obGameMaster.mission = "H6";
	scMatchEnd("P1", "objective", "H6", 30); //the banner, then the H6 briefing
}