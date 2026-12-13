//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDeathKnightIdle;
				break;
			case "walking":
				sprite_index = spDeathKnightWalk;
				break;
			case "attacking":
				sprite_index = spDeathKnightAttack;
				break;
			case "hit":
				sprite_index = spDeathKnightHit;
				break;
			case "dying":
				sprite_index = spDeathKnightDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDeathKnightIdleC;
				break;
			case "walking":
				sprite_index = spDeathKnightWalkC;
				break;
			case "attacking":
				sprite_index = spDeathKnightAttackC;
				break;
			case "hit":
				sprite_index = spDeathKnightHitC;
				break;
			case "dying":
				sprite_index = spDeathKnightDieC;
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
				sprite_index = spDeathKnightIdleU;
				break;
			case "walking":
				sprite_index = spDeathKnightWalkU;
				break;
			case "attacking":
				sprite_index = spDeathKnightAttackU;
				break;
			case "hit":
				sprite_index = spDeathKnightHitU;
				break;
			case "dying":
				sprite_index = spDeathKnightDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDeathKnightIdleCU;
				break;
			case "walking":
				sprite_index = spDeathKnightWalkCU;
				break;
			case "attacking":
				sprite_index = spDeathKnightAttackCU;
				break;
			case "hit":
				sprite_index = spDeathKnightHitCU;
				break;
			case "dying":
				sprite_index = spDeathKnightDieCU;
				break;
		}	
	}
}
