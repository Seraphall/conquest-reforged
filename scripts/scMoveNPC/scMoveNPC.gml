// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scMoveNPC(unit){
	if unit.moving == false
	{
		//Move twice? No attack for you!
		if unit.moved == 1
		{
			unit.attacks = 0;	
		}
		//Are you ranged, and have moved this turn? No attack for you!
		if unit.ranged == true { unit.attacks = 0; }
		unit.moves--;
		unit.image_index = 0;
		unit.destX = x;
		unit.destY = y;
		unit.moving = true;
		unit.alarm[6] = 78;
		alarm[0] = 78;
		if terrain = "bog"
		{
			if unit.flying == false 
			{ 
				if unit.moves > 0 { unit.moves--; }
				else if unit.moves == 0 { unit.slowed = true; }
			}
		}
	}
}