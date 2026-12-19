//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGogIdle;
				break;
			case "walking":
				sprite_index = spGogWalk;
				break;
			case "attacking":
				sprite_index = spGogAttack;
				break;
			case "hit":
				sprite_index = spGogHit;
				break;
			case "dying":
				sprite_index = spGogDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGogIdleC;
				break;
			case "walking":
				sprite_index = spGogWalkC;
				break;
			case "attacking":
				sprite_index = spGogAttackC;
				break;
			case "hit":
				sprite_index = spGogHitC;
				break;
			case "dying":
				sprite_index = spGogDieC;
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
				sprite_index = spGogIdleU;
				break;
			case "walking":
				sprite_index = spGogWalkU;
				break;
			case "attacking":
				sprite_index = spGogAttackU;
				break;
			case "hit":
				sprite_index = spGogHitU;
				break;
			case "dying":
				sprite_index = spGogDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGogIdleCU;
				break;
			case "walking":
				sprite_index = spGogWalkCU;
				break;
			case "attacking":
				sprite_index = spGogAttackCU;
				break;
			case "hit":
				sprite_index = spGogHitCU;
				break;
			case "dying":
				sprite_index = spGogDieCU;
				break;
		}	
	}
}
