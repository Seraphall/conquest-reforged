// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scUnitReset(){
	moves = maxMoves;
	moved = 0;
	attacks = 1;
	if doubleStrike == true { attacks++; }
	if healer == true { healCount = 1; }
	if obGameMaster.activePlayer == pController
	{
		if slowed > 0
		{
			moves -= slowed;
			slowed = 0;
		}
	}
}