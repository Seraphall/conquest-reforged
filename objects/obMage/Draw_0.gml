//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMageIdle;
				break;
			case "walking":
				sprite_index = spMageWalk;
				break;
			case "attacking":
				sprite_index = spMageAttack;
				break;
			case "hit":
				sprite_index = spMageHit;
				break;
			case "dying":
				sprite_index = spMageDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMageIdleC;
				break;
			case "walking":
				sprite_index = spMageWalkC;
				break;
			case "attacking":
				sprite_index = spMageAttackC;
				break;
			case "hit":
				sprite_index = spMageHitC;
				break;
			case "dying":
				sprite_index = spMageDieC;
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
				sprite_index = spMageIdleU;
				break;
			case "walking":
				sprite_index = spMageWalkU;
				break;
			case "attacking":
				sprite_index = spMageAttackU;
				break;
			case "hit":
				sprite_index = spMageHitU;
				break;
			case "dying":
				sprite_index = spMageDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spMageIdleCU;
				break;
			case "walking":
				sprite_index = spMageWalkCU;
				break;
			case "attacking":
				sprite_index = spMageAttackCU;
				break;
			case "hit":
				sprite_index = spMageHitCU;
				break;
			case "dying":
				sprite_index = spMageDieCU;
				break;
		}	
	}
}
