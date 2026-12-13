//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTrollIdle;
				break;
			case "walking":
				sprite_index = spTrollWalk;
				break;
			case "attacking":
				sprite_index = spTrollAttack;
				break;
			case "hit":
				sprite_index = spTrollHit;
				break;
			case "dying":
				sprite_index = spTrollDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTrollIdleC;
				break;
			case "walking":
				sprite_index = spTrollWalkC;
				break;
			case "attacking":
				sprite_index = spTrollAttackC;
				break;
			case "hit":
				sprite_index = spTrollHitC;
				break;
			case "dying":
				sprite_index = spTrollDieC;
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
				sprite_index = spTrollIdleU;
				break;
			case "walking":
				sprite_index = spTrollWalkU;
				break;
			case "attacking":
				sprite_index = spTrollAttackU;
				break;
			case "hit":
				sprite_index = spTrollHitU;
				break;
			case "dying":
				sprite_index = spTrollDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTrollIdleCU;
				break;
			case "walking":
				sprite_index = spTrollWalkCU;
				break;
			case "attacking":
				sprite_index = spTrollAttackCU;
				break;
			case "hit":
				sprite_index = spTrollHitCU;
				break;
			case "dying":
				sprite_index = spTrollDieCU;
				break;
		}	
	}
}
