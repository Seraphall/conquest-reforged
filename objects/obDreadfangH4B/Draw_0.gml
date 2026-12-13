//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDreadfangIdle;
				break;
			case "walking":
				sprite_index = spDreadfangWalk;
				break;
			case "attacking":
				sprite_index = spDreadfangAttack;
				break;
			case "hit":
				sprite_index = spDreadfangHit;
				break;
			case "dying":
				sprite_index = spDreadfangDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDreadfangIdleC;
				break;
			case "walking":
				sprite_index = spDreadfangWalkC;
				break;
			case "attacking":
				sprite_index = spDreadfangAttackC;
				break;
			case "hit":
				sprite_index = spDreadfangHitC;
				break;
			case "dying":
				sprite_index = spDreadfangDieC;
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
				sprite_index = spDreadfangIdleU;
				break;
			case "walking":
				sprite_index = spDreadfangWalkU;
				break;
			case "attacking":
				sprite_index = spDreadfangAttackU;
				break;
			case "hit":
				sprite_index = spDreadfangHitU;
				break;
			case "dying":
				sprite_index = spDreadfangDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDreadfangIdleCU;
				break;
			case "walking":
				sprite_index = spDreadfangWalkCU;
				break;
			case "attacking":
				sprite_index = spDreadfangAttackCU;
				break;
			case "hit":
				sprite_index = spDreadfangHitCU;
				break;
			case "dying":
				sprite_index = spDreadfangDieCU;
				break;
		}	
	}
}
