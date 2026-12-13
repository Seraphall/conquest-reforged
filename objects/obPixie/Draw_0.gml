//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPixieIdle;
				break;
			case "walking":
				sprite_index = spPixieWalk;
				break;
			case "attacking":
				sprite_index = spPixieAttack;
				break;
			case "hit":
				sprite_index = spPixieHit;
				break;
			case "dying":
				sprite_index = spPixieDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPixieIdleC;
				break;
			case "walking":
				sprite_index = spPixieWalkC;
				break;
			case "attacking":
				sprite_index = spPixieAttackC;
				break;
			case "hit":
				sprite_index = spPixieHitC;
				break;
			case "dying":
				sprite_index = spPixieDieC;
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
				sprite_index = spPixieIdleU;
				break;
			case "walking":
				sprite_index = spPixieWalkU;
				break;
			case "attacking":
				sprite_index = spPixieAttackU;
				break;
			case "hit":
				sprite_index = spPixieHitU;
				break;
			case "dying":
				sprite_index = spPixieDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPixieIdleCU;
				break;
			case "walking":
				sprite_index = spPixieWalkCU;
				break;
			case "attacking":
				sprite_index = spPixieAttackCU;
				break;
			case "hit":
				sprite_index = spPixieHitCU;
				break;
			case "dying":
				sprite_index = spPixieDieCU;
				break;
		}	
	}
}
