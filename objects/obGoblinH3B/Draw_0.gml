//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGoblinIdle;
				break;
			case "walking":
				sprite_index = spGoblinWalk;
				break;
			case "attacking":
				sprite_index = spGoblinAttack;
				break;
			case "hit":
				sprite_index = spGoblinHit;
				break;
			case "dying":
				sprite_index = spGoblinDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGoblinIdleC;
				break;
			case "walking":
				sprite_index = spGoblinWalkC;
				break;
			case "attacking":
				sprite_index = spGoblinAttackC;
				break;
			case "hit":
				sprite_index = spGoblinHitC;
				break;
			case "dying":
				sprite_index = spGoblinDieC;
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
				sprite_index = spGoblinIdleU;
				break;
			case "walking":
				sprite_index = spGoblinWalkU;
				break;
			case "attacking":
				sprite_index = spGoblinAttackU;
				break;
			case "hit":
				sprite_index = spGoblinHitU;
				break;
			case "dying":
				sprite_index = spGoblinDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGoblinIdleCU;
				break;
			case "walking":
				sprite_index = spGoblinWalkCU;
				break;
			case "attacking":
				sprite_index = spGoblinAttackCU;
				break;
			case "hit":
				sprite_index = spGoblinHitCU;
				break;
			case "dying":
				sprite_index = spGoblinDieCU;
				break;
		}	
	}
}