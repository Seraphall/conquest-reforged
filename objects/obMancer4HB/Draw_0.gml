//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMancerIdle;
				break;
			case "walking":
				sprite_index = spMancerWalk;
				break;
			case "attacking":
				sprite_index = spMancerAttack;
				break;
			case "hit":
				sprite_index = spMancerHit;
				break;
			case "dying":
				sprite_index = spMancerDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMancerIdleC;
				break;
			case "walking":
				sprite_index = spMancerWalkC;
				break;
			case "attacking":
				sprite_index = spMancerAttackC;
				break;
			case "hit":
				sprite_index = spMancerHitC;
				break;
			case "dying":
				sprite_index = spMancerDieC;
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
				sprite_index = spMancerIdleU;
				break;
			case "walking":
				sprite_index = spMancerWalkU;
				break;
			case "attacking":
				sprite_index = spMancerAttackU;
				break;
			case "hit":
				sprite_index = spMancerHitU;
				break;
			case "dying":
				sprite_index = spMancerDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMancerIdleCU;
				break;
			case "walking":
				sprite_index = spMancerWalkCU;
				break;
			case "attacking":
				sprite_index = spMancerAttackCU;
				break;
			case "hit":
				sprite_index = spMancerHitCU;
				break;
			case "dying":
				sprite_index = spMancerDieCU;
				break;
		}	
	}
}
