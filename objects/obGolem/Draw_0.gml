//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGolemIdle;
				break;
			case "walking":
				sprite_index = spGolemWalk;
				break;
			case "attacking":
				sprite_index = spGolemAttack;
				break;
			case "hit":
				sprite_index = spGolemHit;
				break;
			case "dying":
				sprite_index = spGolemDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGolemIdleC;
				break;
			case "walking":
				sprite_index = spGolemWalkC;
				break;
			case "attacking":
				sprite_index = spGolemAttackC;
				break;
			case "hit":
				sprite_index = spGolemHitC;
				break;
			case "dying":
				sprite_index = spGolemDieC;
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
			sprite_index = spGolemIdleU;
			break;
		case "walking":
			sprite_index = spGolemWalkU;
			break;
		case "attacking":
			sprite_index = spGolemAttackU;
			break;
		case "hit":
			sprite_index = spGolemHitU;
			break;
		case "dying":
			sprite_index = spGolemDieU;
			break;
		}
	}
	else
	{
		switch (state)
		{
		case "idle":
			sprite_index = spGolemIdleCU;
			break;
		case "walking":
			sprite_index = spGolemWalkCU;
			break;
		case "attacking":
			sprite_index = spGolemAttackCU;
			break;
		case "hit":
			sprite_index = spGolemHitCU;
			break;
		case "dying":
			sprite_index = spGolemDieCU;
			break;
		}	
	}
}
