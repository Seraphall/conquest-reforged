//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPaladinIdle;
				break;
			case "walking":
				sprite_index = spPaladinWalk;
				break;
			case "attacking":
				sprite_index = spPaladinAttack;
				break;
			case "hit":
				sprite_index = spPaladinHit;
				break;
			case "dying":
				sprite_index = spPaladinDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPaladinIdleC;
				break;
			case "walking":
				sprite_index = spPaladinWalkC;
				break;
			case "attacking":
				sprite_index = spPaladinAttackC;
				break;
			case "hit":
				sprite_index = spPaladinHitC;
				break;
			case "dying":
				sprite_index = spPaladinDieC;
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
				sprite_index = spPaladinIdleU;
				break;
			case "walking":
				sprite_index = spPaladinWalkU;
				break;
			case "attacking":
				sprite_index = spPaladinAttackU;
				break;
			case "hit":
				sprite_index = spPaladinHitU;
				break;
			case "dying":
				sprite_index = spPaladinDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPaladinIdleCU;
				break;
			case "walking":
				sprite_index = spPaladinWalkCU;
				break;
			case "attacking":
				sprite_index = spPaladinAttackCU;
				break;
			case "hit":
				sprite_index = spPaladinHitCU;
				break;
			case "dying":
				sprite_index = spPaladinDieCU;
				break;
		}	
	}
}
