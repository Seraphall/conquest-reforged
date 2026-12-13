/// @desc
if obGameMaster.turnNumber == 0
{
	instance_change(obTileImpassC, false);
	terrain = "none";
	passable = "false";
	scRandomImpass();
}