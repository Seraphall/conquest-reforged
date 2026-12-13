//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGremlinIdle;
				break;
			case "walking":
				sprite_index = spGremlinWalk;
				break;
			case "attacking":
				sprite_index = spGremlinAttack;
				break;
			case "hit":
				sprite_index = spGremlinHit;
				break;
			case "dying":
				sprite_index = spGremlinDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGremlinIdleC;
				break;
			case "walking":
				sprite_index = spGremlinWalkC;
				break;
			case "attacking":
				sprite_index = spGremlinAttackC;
				break;
			case "hit":
				sprite_index = spGremlinHitC;
				break;
			case "dying":
				sprite_index = spGremlinDieC;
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
				sprite_index = spGremlinIdleU;
				break;
			case "walking":
				sprite_index = spGremlinWalkU;
				break;
			case "attacking":
				sprite_index = spGremlinAttackU;
				break;
			case "hit":
				sprite_index = spGremlinHitU;
				break;
			case "dying":
				sprite_index = spGremlinDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGremlinIdleCU;
				break;
			case "walking":
				sprite_index = spGremlinWalkCU;
				break;
			case "attacking":
				sprite_index = spGremlinAttackCU;
				break;
			case "hit":
				sprite_index = spGremlinHitCU;
				break;
			case "dying":
				sprite_index = spGremlinDieCU;
				break;
		}	
	}
}
