//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spArcherIdle;
				break;
			case "walking":
				sprite_index = spArcherWalk;
				break;
			case "attacking":
				sprite_index = spArcherAttack;
				break;
			case "hit":
				sprite_index = spArcherHit;
				break;
			case "dying":
				sprite_index = spArcherDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spArcherIdleC;
				break;
			case "walking":
				sprite_index = spArcherWalkC;
				break;
			case "attacking":
				sprite_index = spArcherAttackC;
				break;
			case "hit":
				sprite_index = spArcherHitC;
				break;
			case "dying":
				sprite_index = spArcherDieC;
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
				sprite_index = spArcherIdleU;
				break;
			case "walking":
				sprite_index = spArcherWalkU;
				break;
			case "attacking":
				sprite_index = spArcherAttackU;
				break;
			case "hit":
				sprite_index = spArcherHitU;
				break;
			case "dying":
				sprite_index = spArcherDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spArcherIdleCU;
				break;
			case "walking":
				sprite_index = spArcherWalkCU;
				break;
			case "attacking":
				sprite_index = spArcherAttackCU;
				break;
			case "hit":
				sprite_index = spArcherHitCU;
				break;
			case "dying":
				sprite_index = spArcherDieCU;
				break;
		}	
	}
}
