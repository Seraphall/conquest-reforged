//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSpearmanIdle;
				break;
			case "walking":
				sprite_index = spSpearmanWalk;
				break;
			case "attacking":
				sprite_index = spSpearmanAttack;
				break;
			case "hit":
				sprite_index = spSpearmanHit;
				break;
			case "dying":
				sprite_index = spSpearmanDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSpearmanIdleC;
				break;
			case "walking":
				sprite_index = spSpearmanWalkC;
				break;
			case "attacking":
				sprite_index = spSpearmanAttackC;
				break;
			case "hit":
				sprite_index = spSpearmanHitC;
				break;
			case "dying":
				sprite_index = spSpearmanDieC;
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
				sprite_index = spSpearmanIdleU;
				break;
			case "walking":
				sprite_index = spSpearmanWalkU;
				break;
			case "attacking":
				sprite_index = spSpearmanAttackU;
				break;
			case "hit":
				sprite_index = spSpearmanHitU;
				break;
			case "dying":
				sprite_index = spSpearmanDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSpearmanIdleCU;
				break;
			case "walking":
				sprite_index = spSpearmanWalkCU;
				break;
			case "attacking":
				sprite_index = spSpearmanAttackCU;
				break;
			case "hit":
				sprite_index = spSpearmanHitCU;
				break;
			case "dying":
				sprite_index = spSpearmanDieCU;
				break;
		}	
	}
}
