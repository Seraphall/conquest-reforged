//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStalkerIdle;
				break;
			case "walking":
				sprite_index = spStalkerWalk;
				break;
			case "attacking":
				sprite_index = spStalkerAttack;
				break;
			case "hit":
				sprite_index = spStalkerHit;
				break;
			case "dying":
				sprite_index = spStalkerDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStalkerIdleC;
				break;
			case "walking":
				sprite_index = spStalkerWalkC;
				break;
			case "attacking":
				sprite_index = spStalkerAttackC;
				break;
			case "hit":
				sprite_index = spStalkerHitC;
				break;
			case "dying":
				sprite_index = spStalkerDieC;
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
				sprite_index = spStalkerIdleU;
				break;
			case "walking":
				sprite_index = spStalkerWalkU;
				break;
			case "attacking":
				sprite_index = spStalkerAttackU;
				break;
			case "hit":
				sprite_index = spStalkerHitU;
				break;
			case "dying":
				sprite_index = spStalkerDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStalkerIdleCU;
				break;
			case "walking":
				sprite_index = spStalkerWalkCU;
				break;
			case "attacking":
				sprite_index = spStalkerAttackCU;
				break;
			case "hit":
				sprite_index = spStalkerHitCU;
				break;
			case "dying":
				sprite_index = spStalkerDieCU;
				break;
		}	
	}
}
