//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSpiderIdle;
				break;
			case "walking":
				sprite_index = spSpiderWalk;
				break;
			case "attacking":
				sprite_index = spSpiderAttack;
				break;
			case "hit":
				sprite_index = spSpiderHit;
				break;
			case "dying":
				sprite_index = spSpiderDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSpiderIdleC;
				break;
			case "walking":
				sprite_index = spSpiderWalkC;
				break;
			case "attacking":
				sprite_index = spSpiderAttackC;
				break;
			case "hit":
				sprite_index = spSpiderHitC;
				break;
			case "dying":
				sprite_index = spSpiderDieC;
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
				sprite_index = spSpiderIdleU;
				break;
			case "walking":
				sprite_index = spSpiderWalkU;
				break;
			case "attacking":
				sprite_index = spSpiderAttackU;
				break;
			case "hit":
				sprite_index = spSpiderHitU;
				break;
			case "dying":
				sprite_index = spSpiderDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSpiderIdleCU;
				break;
			case "walking":
				sprite_index = spSpiderWalkCU;
				break;
			case "attacking":
				sprite_index = spSpiderAttackCU;
				break;
			case "hit":
				sprite_index = spSpiderHitCU;
				break;
			case "dying":
				sprite_index = spSpiderDieCU;
				break;
		}	
	}
}
