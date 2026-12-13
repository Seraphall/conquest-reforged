//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spYetiIdle;
				break;
			case "walking":
				sprite_index = spYetiWalk;
				break;
			case "attacking":
				sprite_index = spYetiAttack;
				break;
			case "hit":
				sprite_index = spYetiHit;
				break;
			case "dying":
				sprite_index = spYetiDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spYetiIdleC;
				break;
			case "walking":
				sprite_index = spYetiWalkC;
				break;
			case "attacking":
				sprite_index = spYetiAttackC;
				break;
			case "hit":
				sprite_index = spYetiHitC;
				break;
			case "dying":
				sprite_index = spYetiDieC;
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
				sprite_index = spYetiIdleU;
				break;
			case "walking":
				sprite_index = spYetiWalkU;
				break;
			case "attacking":
				sprite_index = spYetiAttackU;
				break;
			case "hit":
				sprite_index = spYetiHitU;
				break;
			case "dying":
				sprite_index = spYetiDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spYetiIdleCU;
				break;
			case "walking":
				sprite_index = spYetiWalkCU;
				break;
			case "attacking":
				sprite_index = spYetiAttackCU;
				break;
			case "hit":
				sprite_index = spYetiHitCU;
				break;
			case "dying":
				sprite_index = spYetiDieCU;
				break;
		}	
	}
}
