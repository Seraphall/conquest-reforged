//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMinionIdle;
				break;
			case "walking":
				sprite_index = spMinionWalk;
				break;
			case "attacking":
				sprite_index = spMinionAttack;
				break;
			case "hit":
				sprite_index = spMinionHit;
				break;
			case "dying":
				sprite_index = spMinionDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMinionIdleC;
				break;
			case "walking":
				sprite_index = spMinionWalkC;
				break;
			case "attacking":
				sprite_index = spMinionAttackC;
				break;
			case "hit":
				sprite_index = spMinionHitC;
				break;
			case "dying":
				sprite_index = spMinionDieC;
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
				sprite_index = spMinionIdleU;
				break;
			case "walking":
				sprite_index = spMinionWalkU;
				break;
			case "attacking":
				sprite_index = spMinionAttackU;
				break;
			case "hit":
				sprite_index = spMinionHitU;
				break;
			case "dying":
				sprite_index = spMinionDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMinionIdleCU;
				break;
			case "walking":
				sprite_index = spMinionWalkCU;
				break;
			case "attacking":
				sprite_index = spMinionAttackCU;
				break;
			case "hit":
				sprite_index = spMinionHitCU;
				break;
			case "dying":
				sprite_index = spMinionDieCU;
				break;
		}	
	}
}
