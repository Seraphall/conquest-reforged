//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spCentaurIdle;
				break;
			case "walking":
				sprite_index = spCentaurWalk;
				break;
			case "attacking":
				sprite_index = spCentaurAttack;
				break;
			case "hit":
				sprite_index = spCentaurHit;
				break;
			case "dying":
				sprite_index = spCentaurDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spCentaurIdleC;
				break;
			case "walking":
				sprite_index = spCentaurWalkC;
				break;
			case "attacking":
				sprite_index = spCentaurAttackC;
				break;
			case "hit":
				sprite_index = spCentaurHitC;
				break;
			case "dying":
				sprite_index = spCentaurDieC;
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
				sprite_index = spCentaurIdleU;
				break;
			case "walking":
				sprite_index = spCentaurWalkU;
				break;
			case "attacking":
				sprite_index = spCentaurAttackU;
				break;
			case "hit":
				sprite_index = spCentaurHitU;
				break;
			case "dying":
				sprite_index = spCentaurDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spCentaurIdleCU;
				break;
			case "walking":
				sprite_index = spCentaurWalkCU;
				break;
			case "attacking":
				sprite_index = spCentaurAttackCU;
				break;
			case "hit":
				sprite_index = spCentaurHitCU;
				break;
			case "dying":
				sprite_index = spCentaurDieCU;
				break;
		}	
	}
}