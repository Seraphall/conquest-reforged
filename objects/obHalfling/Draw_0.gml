//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHalflingIdle;
				break;
			case "walking":
				sprite_index = spHalflingWalk;
				break;
			case "attacking":
				sprite_index = spHalflingAttack;
				break;
			case "hit":
				sprite_index = spHalflingHit;
				break;
			case "dying":
				sprite_index = spHalflingDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHalflingIdleC;
				break;
			case "walking":
				sprite_index = spHalflingWalkC;
				break;
			case "attacking":
				sprite_index = spHalflingAttackC;
				break;
			case "hit":
				sprite_index = spHalflingHitC;
				break;
			case "dying":
				sprite_index = spHalflingDieC;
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
				sprite_index = spHalflingIdleU;
				break;
			case "walking":
				sprite_index = spHalflingWalkU;
				break;
			case "attacking":
				sprite_index = spHalflingAttackU;
				break;
			case "hit":
				sprite_index = spHalflingHitU;
				break;
			case "dying":
				sprite_index = spHalflingDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHalflingIdleCU;
				break;
			case "walking":
				sprite_index = spHalflingWalkCU;
				break;
			case "attacking":
				sprite_index = spHalflingAttackCU;
				break;
			case "hit":
				sprite_index = spHalflingHitCU;
				break;
			case "dying":
				sprite_index = spHalflingDieCU;
				break;
		}	
	}
}
