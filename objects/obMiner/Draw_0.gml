//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMinerIdle;
				break;
			case "walking":
				sprite_index = spMinerWalk;
				break;
			case "attacking":
				sprite_index = spMinerAttack;
				break;
			case "hit":
				sprite_index = spMinerHit;
				break;
			case "dying":
				sprite_index = spMinerDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMinerIdleC;
				break;
			case "walking":
				sprite_index = spMinerWalkC;
				break;
			case "attacking":
				sprite_index = spMinerAttackC;
				break;
			case "hit":
				sprite_index = spMinerHitC;
				break;
			case "dying":
				sprite_index = spMinerDieC;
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
				sprite_index = spMinerIdleU;
				break;
			case "walking":
				sprite_index = spMinerWalkU;
				break;
			case "attacking":
				sprite_index = spMinerAttackU;
				break;
			case "hit":
				sprite_index = spMinerHitU;
				break;
			case "dying":
				sprite_index = spMinerDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMinerIdleCU;
				break;
			case "walking":
				sprite_index = spMinerWalkCU;
				break;
			case "attacking":
				sprite_index = spMinerAttackCU;
				break;
			case "hit":
				sprite_index = spMinerHitCU;
				break;
			case "dying":
				sprite_index = spMinerDieCU;
				break;
		}	
	}
}
