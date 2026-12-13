//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGhostIdle;
				break;
			case "walking":
				sprite_index = spGhostWalk;
				break;
			case "attacking":
				sprite_index = spGhostAttack;
				break;
			case "hit":
				sprite_index = spGhostHit;
				break;
			case "dying":
				sprite_index = spGhostDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGhostIdleC;
				break;
			case "walking":
				sprite_index = spGhostWalkC;
				break;
			case "attacking":
				sprite_index = spGhostAttackC;
				break;
			case "hit":
				sprite_index = spGhostHitC;
				break;
			case "dying":
				sprite_index = spGhostDieC;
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
				sprite_index = spGhostIdleU;
				break;
			case "walking":
				sprite_index = spGhostWalkU;
				break;
			case "attacking":
				sprite_index = spGhostAttackU;
				break;
			case "hit":
				sprite_index = spGhostHitU;
				break;
			case "dying":
				sprite_index = spGhostDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGhostIdleCU;
				break;
			case "walking":
				sprite_index = spGhostWalkCU;
				break;
			case "attacking":
				sprite_index = spGhostAttackCU;
				break;
			case "hit":
				sprite_index = spGhostHitCU;
				break;
			case "dying":
				sprite_index = spGhostDieCU;
				break;
		}	
	}
}
