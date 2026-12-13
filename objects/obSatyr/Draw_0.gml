//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSatyrIdle;
				break;
			case "walking":
				sprite_index = spSatyrWalk;
				break;
			case "attacking":
				sprite_index = spSatyrAttack;
				break;
			case "hit":
				sprite_index = spSatyrHit;
				break;
			case "dying":
				sprite_index = spSatyrDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSatyrIdleC;
				break;
			case "walking":
				sprite_index = spSatyrWalkC;
				break;
			case "attacking":
				sprite_index = spSatyrAttackC;
				break;
			case "hit":
				sprite_index = spSatyrHitC;
				break;
			case "dying":
				sprite_index = spSatyrDieC;
				break;
		}	
	}
}
else
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSatyrIdleU;
				break;
			case "walking":
				sprite_index = spSatyrWalkU;
				break;
			case "attacking":
				sprite_index = spSatyrAttackU;
				break;
			case "hit":
				sprite_index = spSatyrHitU;
				break;
			case "dying":
				sprite_index = spSatyrDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSatyrIdleCU;
				break;
			case "walking":
				sprite_index = spSatyrWalkCU;
				break;
			case "attacking":
				sprite_index = spSatyrAttackCU;
				break;
			case "hit":
				sprite_index = spSatyrHitCU;
				break;
			case "dying":
				sprite_index = spSatyrDieCU;
				break;
		}	
	}
}
