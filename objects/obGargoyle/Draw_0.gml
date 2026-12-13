//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGargoyleIdle;
				break;
			case "walking":
				sprite_index = spGargoyleWalk;
				break;
			case "attacking":
				sprite_index = spGargoyleAttack;
				break;
			case "hit":
				sprite_index = spGargoyleHit;
				break;
			case "dying":
				sprite_index = spGargoyleDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGargoyleIdleC;
				break;
			case "walking":
				sprite_index = spGargoyleWalkC;
				break;
			case "attacking":
				sprite_index = spGargoyleAttackC;
				break;
			case "hit":
				sprite_index = spGargoyleHitC;
				break;
			case "dying":
				sprite_index = spGargoyleDieC;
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
				sprite_index = spGargoyleIdleU;
				break;
			case "walking":
				sprite_index = spGargoyleWalkU;
				break;
			case "attacking":
				sprite_index = spGargoyleAttackU;
				break;
			case "hit":
				sprite_index = spGargoyleHitU;
				break;
			case "dying":
				sprite_index = spGargoyleDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGargoyleIdleCU;
				break;
			case "walking":
				sprite_index = spGargoyleWalkCU;
				break;
			case "attacking":
				sprite_index = spGargoyleAttackCU;
				break;
			case "hit":
				sprite_index = spGargoyleHitCU;
				break;
			case "dying":
				sprite_index = spGargoyleDieCU;
				break;
		}	
	}
}
