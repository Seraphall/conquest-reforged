// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
/// Move _unit onto this tile (run in the tile's scope). See scCmdMoveApply.
function scMove(_unit){
	scMoveSound();
	if _unit.moving == false
	{
		//Move twice? No attack for you!
		if _unit.moved == 1
		{
			_unit.attacks = 0;	
		}
		//Are you ranged, and have moved this turn? No attack for you!
		if _unit.ranged == true { _unit.attacks = 0; }
		_unit.moves--;
		_unit.image_index = 0;
		_unit.destX = x;
		_unit.destY = y;
		_unit.moving = true;
		_unit.alarm[6] = 78;
		alarm[0] = 78;
		if terrain = "bog"
		{
			if _unit.flying == false 
			{ 
				if _unit.moves > 0 { _unit.moves--; }
				else if _unit.moves == 0 { _unit.slowed = true; }
			}
		}
	}
}