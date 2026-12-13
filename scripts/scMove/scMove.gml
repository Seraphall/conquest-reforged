// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scMove(){
	scMoveSound();
	if obGameMaster.activePlayer.selectedUnit.moving == false
	{
		//Move twice? No attack for you!
		if obGameMaster.activePlayer.selectedUnit.moved == 1
		{
			obGameMaster.activePlayer.selectedUnit.attacks = 0;	
		}
		//Are you ranged, and have moved this turn? No attack for you!
		if obGameMaster.activePlayer.selectedUnit.ranged == true { obGameMaster.activePlayer.selectedUnit.attacks = 0; }
		obGameMaster.activePlayer.selectedUnit.moves--;
		obGameMaster.activePlayer.selectedUnit.image_index = 0;
		obGameMaster.activePlayer.selectedUnit.destX = x;
		obGameMaster.activePlayer.selectedUnit.destY = y;
		obGameMaster.activePlayer.selectedUnit.moving = true;
		obGameMaster.activePlayer.selectedUnit.alarm[6] = 78;
		alarm[0] = 78;
		if terrain = "bog"
		{
			if obGameMaster.activePlayer.selectedUnit.flying == false 
			{ 
				if obGameMaster.activePlayer.selectedUnit.moves > 0 { obGameMaster.activePlayer.selectedUnit.moves--; }
				else if obGameMaster.activePlayer.selectedUnit.moves == 0 { obGameMaster.activePlayer.selectedUnit.slowed = true; }
			}
		}
	}
}