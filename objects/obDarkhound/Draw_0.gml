//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDarkhoundIdle;
				break;
			case "walking":
				sprite_index = spDarkhoundWalk;
				break;
			case "attacking":
				sprite_index = spDarkhoundAttack;
				break;
			case "hit":
				sprite_index = spDarkhoundHit;
				break;
			case "dying":
				sprite_index = spDarkhoundDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDarkhoundIdleC;
				break;
			case "walking":
				sprite_index = spDarkhoundWalkC;
				break;
			case "attacking":
				sprite_index = spDarkhoundAttackC;
				break;
			case "hit":
				sprite_index = spDarkhoundHitC;
				break;
			case "dying":
				sprite_index = spDarkhoundDieC;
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
				sprite_index = spDarkhoundIdleU;
				break;
			case "walking":
				sprite_index = spDarkhoundWalkU;
				break;
			case "attacking":
				sprite_index = spDarkhoundAttackU;
				break;
			case "hit":
				sprite_index = spDarkhoundHitU;
				break;
			case "dying":
				sprite_index = spDarkhoundDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDarkhoundIdleCU;
				break;
			case "walking":
				sprite_index = spDarkhoundWalkCU;
				break;
			case "attacking":
				sprite_index = spDarkhoundAttackCU;
				break;
			case "hit":
				sprite_index = spDarkhoundHitCU;
				break;
			case "dying":
				sprite_index = spDarkhoundDieCU;
				break;
		}	
	}
}
