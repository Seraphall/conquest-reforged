//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGriffinIdle;
				break;
			case "walking":
				sprite_index = spGriffinWalk;
				break;
			case "attacking":
				sprite_index = spGriffinAttack;
				break;
			case "hit":
				sprite_index = spGriffinHit;
				break;
			case "dying":
				sprite_index = spGriffinDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGriffinIdleC;
				break;
			case "walking":
				sprite_index = spGriffinWalkC;
				break;
			case "attacking":
				sprite_index = spGriffinAttackC;
				break;
			case "hit":
				sprite_index = spGriffinHitC;
				break;
			case "dying":
				sprite_index = spGriffinDieC;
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
				sprite_index = spGriffinIdleU;
				break;
			case "walking":
				sprite_index = spGriffinWalkU;
				break;
			case "attacking":
				sprite_index = spGriffinAttackU;
				break;
			case "hit":
				sprite_index = spGriffinHitU;
				break;
			case "dying":
				sprite_index = spGriffinDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spGriffinIdleCU;
				break;
			case "walking":
				sprite_index = spGriffinWalkCU;
				break;
			case "attacking":
				sprite_index = spGriffinAttackCU;
				break;
			case "hit":
				sprite_index = spGriffinHitCU;
				break;
			case "dying":
				sprite_index = spGriffinDieCU;
				break;
		}	
	}
}
