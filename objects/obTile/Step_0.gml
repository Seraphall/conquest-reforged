/// @description Check for occupancy
if position_meeting(x, y, obAbsoluteUnit)
{ 
	occupied = true;
	occupying = instance_position(x, y, obAbsoluteUnit);
}
else if position_meeting(x, y, obNPCBuilding)
{
	occupied = true;
}
else if position_meeting(x, y, obTownH6) //H6's town
{
	occupied = true;
}
else if position_meeting(x, y, obVillageH1) //H1's villages
{
	occupied = true;
}
else
{
	occupied = false;
	occupying = noone;
}

//Create "Fog of War"
if obGameMaster.turnNumber > 0 && shadowTrig == false
{
	shadowTrig = true;
	instance_create_depth(x, y, depth - 1000, obTileShadow);
}