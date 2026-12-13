// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scAttackNPC(){
	if obGameMaster.activePlayer == obPlayer2
	{
		if targetTile.p1Occupy == true
		{
			if attacks > 0
			{
				with (targetTile.occupying)
				{
					scAttack(other.id);
				}
			}
		}
		else { obNPCTurnTracker.alarm[0] = 10; }
	}
}