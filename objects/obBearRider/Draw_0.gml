//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spBearRiderIdle;
				break;
			case "walking":
				sprite_index = spBearRiderWalk;
				break;
			case "attacking":
				sprite_index = spBearRiderAttack;
				break;
			case "hit":
				sprite_index = spBearRiderHit;
				break;
			case "dying":
				sprite_index = spBearRiderDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spBearRiderIdleC;
				break;
			case "walking":
				sprite_index = spBearRiderWalkC;
				break;
			case "attacking":
				sprite_index = spBearRiderAttackC;
				break;
			case "hit":
				sprite_index = spBearRiderHitC;
				break;
			case "dying":
				sprite_index = spBearRiderDieC;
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
				sprite_index = spBearRiderIdleU;
				break;
			case "walking":
				sprite_index = spBearRiderWalkU;
				break;
			case "attacking":
				sprite_index = spBearRiderAttackU;
				break;
			case "hit":
				sprite_index = spBearRiderHitU;
				break;
			case "dying":
				sprite_index = spBearRiderDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spBearRiderIdleCU;
				break;
			case "walking":
				sprite_index = spBearRiderWalkCU;
				break;
			case "attacking":
				sprite_index = spBearRiderAttackCU;
				break;
			case "hit":
				sprite_index = spBearRiderHitCU;
				break;
			case "dying":
				sprite_index = spBearRiderDieCU;
				break;
		}	
	}
}
