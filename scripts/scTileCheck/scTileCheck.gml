// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scTileCheck(){
	//Check if unit is in Deployent Zone
	if position_meeting(x, y, obTileP1D) || position_meeting(x, y, obTileP2D) { tile = "D"; }
	else { tile = "F"; }
	//Check tile type
	if position_meeting(x, y, obTile) == true { tileType = instance_position(x, y, obTile).terrain; }
}