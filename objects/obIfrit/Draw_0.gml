//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spIfritIdle;
				break;
			case "walking":
				sprite_index = spIfritWalk;
				break;
			case "attacking":
				sprite_index = spIfritAttack;
				break;
			case "hit":
				sprite_index = spIfritHit;
				break;
			case "dying":
				sprite_index = spIfritDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spIfritIdleC;
				break;
			case "walking":
				sprite_index = spIfritWalkC;
				break;
			case "attacking":
				sprite_index = spIfritAttackC;
				break;
			case "hit":
				sprite_index = spIfritHitC;
				break;
			case "dying":
				sprite_index = spIfritDieC;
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
				sprite_index = spIfritIdleU;
				break;
			case "walking":
				sprite_index = spIfritWalkU;
				break;
			case "attacking":
				sprite_index = spIfritAttackU;
				break;
			case "hit":
				sprite_index = spIfritHitU;
				break;
			case "dying":
				sprite_index = spIfritDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spIfritIdleCU;
				break;
			case "walking":
				sprite_index = spIfritWalkCU;
				break;
			case "attacking":
				sprite_index = spIfritAttackCU;
				break;
			case "hit":
				sprite_index = spIfritHitCU;
				break;
			case "dying":
				sprite_index = spIfritDieCU;
				break;
		}	
	}
}
