//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spNecromancerIdle;
				break;
			case "walking":
				sprite_index = spNecromancerWalk;
				break;
			case "attacking":
				sprite_index = spNecromancerAttack;
				break;
			case "hit":
				sprite_index = spNecromancerHit;
				break;
			case "dying":
				sprite_index = spNecromancerDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spNecromancerIdleC;
				break;
			case "walking":
				sprite_index = spNecromancerWalkC;
				break;
			case "attacking":
				sprite_index = spNecromancerAttackC;
				break;
			case "hit":
				sprite_index = spNecromancerHitC;
				break;
			case "dying":
				sprite_index = spNecromancerDieC;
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
				sprite_index = spNecromancerIdleU;
				break;
			case "walking":
				sprite_index = spNecromancerWalkU;
				break;
			case "attacking":
				sprite_index = spNecromancerAttackU;
				break;
			case "hit":
				sprite_index = spNecromancerHitU;
				break;
			case "dying":
				sprite_index = spNecromancerDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spNecromancerIdleCU;
				break;
			case "walking":
				sprite_index = spNecromancerWalkCU;
				break;
			case "attacking":
				sprite_index = spNecromancerAttackCU;
				break;
			case "hit":
				sprite_index = spNecromancerHitCU;
				break;
			case "dying":
				sprite_index = spNecromancerDieCU;
				break;
		}	
	}
}
