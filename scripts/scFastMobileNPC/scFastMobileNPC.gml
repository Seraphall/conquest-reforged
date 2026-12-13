// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scFastMobileNPC(){
	if targetTile.occupied == false && targetTile.occupier == noone
	{
		alarm[9] = 15;
		alarm[10] = 105;
		alarm[11] = 105;
	}
	else if targetTile.p1Occupy == true
	{
		alarm[10] = 15;
		alarm[9] = 210;
	}
	else if targetTile.p2Occupy == true { obNPCTurnTracker.alarm[0] = 10; }
}