//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDruidIdle;
				break;
			case "walking":
				sprite_index = spDruidWalk;
				break;
			case "attacking":
				sprite_index = spDruidSpecial;
				break;
			case "hit":
				sprite_index = spDruidHit;
				break;
			case "dying":
				sprite_index = spDruidDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDruidIdleC;
				break;
			case "walking":
				sprite_index = spDruidWalkC;
				break;
			case "attacking":
				sprite_index = spDruidSpecialC;
				break;
			case "hit":
				sprite_index = spDruidHitC;
				break;
			case "dying":
				sprite_index = spDruidDieC;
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
				sprite_index = spDruidIdleU;
				break;
			case "walking":
				sprite_index = spDruidWalkU;
				break;
			case "attacking":
				sprite_index = spDruidSpecialU;
				break;
			case "hit":
				sprite_index = spDruidHitU;
				break;
			case "dying":
				sprite_index = spDruidDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDruidIdleCU;
				break;
			case "walking":
				sprite_index = spDruidWalkCU;
				break;
			case "attacking":
				sprite_index = spDruidSpecialCU;
				break;
			case "hit":
				sprite_index = spDruidHitCU;
				break;
			case "dying":
				sprite_index = spDruidDieCU;
				break;
		}	
	}
}
