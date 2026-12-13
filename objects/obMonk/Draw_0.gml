//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMonkIdle;
				break;
			case "walking":
				sprite_index = spMonkWalk;
				break;
			case "attacking":
				sprite_index = spMonkAttack;
				break;
			case "hit":
				sprite_index = spMonkHit;
				break;
			case "dying":
				sprite_index = spMonkDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMonkIdleC;
				break;
			case "walking":
				sprite_index = spMonkWalkC;
				break;
			case "attacking":
				sprite_index = spMonkAttackC;
				break;
			case "hit":
				sprite_index = spMonkHitC;
				break;
			case "dying":
				sprite_index = spMonkDieC;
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
				sprite_index = spMonkIdleU;
				break;
			case "walking":
				sprite_index = spMonkWalkU;
				break;
			case "attacking":
				sprite_index = spMonkAttackU;
				break;
			case "hit":
				sprite_index = spMonkHitU;
				break;
			case "dying":
				sprite_index = spMonkDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMonkIdleCU;
				break;
			case "walking":
				sprite_index = spMonkWalkCU;
				break;
			case "attacking":
				sprite_index = spMonkAttackCU;
				break;
			case "hit":
				sprite_index = spMonkHitCU;
				break;
			case "dying":
				sprite_index = spMonkDieCU;
				break;
		}	
	}
}
