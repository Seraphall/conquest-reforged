//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDjinnIdle;
				break;
			case "walking":
				sprite_index = spDjinnWalk;
				break;
			case "attacking":
				sprite_index = spDjinnAttack;
				break;
			case "hit":
				sprite_index = spDjinnHit;
				break;
			case "dying":
				sprite_index = spDjinnDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDjinnIdleC;
				break;
			case "walking":
				sprite_index = spDjinnWalkC;
				break;
			case "attacking":
				sprite_index = spDjinnAttackC;
				break;
			case "hit":
				sprite_index = spDjinnHitC;
				break;
			case "dying":
				sprite_index = spDjinnDieC;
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
				sprite_index = spDjinnIdleU;
				break;
			case "walking":
				sprite_index = spDjinnWalkU;
				break;
			case "attacking":
				sprite_index = spDjinnAttackU;
				break;
			case "hit":
				sprite_index = spDjinnHitU;
				break;
			case "dying":
				sprite_index = spDjinnDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDjinnIdleCU;
				break;
			case "walking":
				sprite_index = spDjinnWalkCU;
				break;
			case "attacking":
				sprite_index = spDjinnAttackCU;
				break;
			case "hit":
				sprite_index = spDjinnHitCU;
				break;
			case "dying":
				sprite_index = spDjinnDieCU;
				break;
		}	
	}
}
