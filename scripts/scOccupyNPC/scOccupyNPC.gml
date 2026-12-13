// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scOccupyNPC(baseAdj){
	if obGameMaster.activePlayer == obPlayer2
	{
		if targetTile.occupied == false && targetTile.occupier == noone
		{
			if moves > 0
			{
				with (targetTile)
				{
					occupier = other.id;
					scMoveNPC(other.id);
				}
				if targetTile == baseAdj { alarm[0] = 105; }
			}
			else { obNPCTurnTracker.alarm[0] = 10; }
		}
	}
}