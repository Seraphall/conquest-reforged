//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPikemanIdle;
				break;
			case "walking":
				sprite_index = spPikemanWalk;
				break;
			case "attacking":
				sprite_index = spPikemanAttack;
				break;
			case "hit":
				sprite_index = spPikemanHit;
				break;
			case "dying":
				sprite_index = spPikemanDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPikemanIdleC;
				break;
			case "walking":
				sprite_index = spPikemanWalkC;
				break;
			case "attacking":
				sprite_index = spPikemanAttackC;
				break;
			case "hit":
				sprite_index = spPikemanHitC;
				break;
			case "dying":
				sprite_index = spPikemanDieC;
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
				sprite_index = spPikemanIdleU;
				break;
			case "walking":
				sprite_index = spPikemanWalkU;
				break;
			case "attacking":
				sprite_index = spPikemanAttackU;
				break;
			case "hit":
				sprite_index = spPikemanHitU;
				break;
			case "dying":
				sprite_index = spPikemanDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spPikemanIdleCU;
				break;
			case "walking":
				sprite_index = spPikemanWalkCU;
				break;
			case "attacking":
				sprite_index = spPikemanAttackCU;
				break;
			case "hit":
				sprite_index = spPikemanHitCU;
				break;
			case "dying":
				sprite_index = spPikemanDieCU;
				break;
		}	
	}
}
