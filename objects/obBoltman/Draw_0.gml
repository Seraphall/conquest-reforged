//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spBoltmanIdle;
				break;
			case "walking":
				sprite_index = spBoltmanWalk;
				break;
			case "attacking":
				sprite_index = spBoltmanAttack;
				break;
			case "hit":
				sprite_index = spBoltmanHit;
				break;
			case "dying":
				sprite_index = spBoltmanDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spBoltmanIdleC;
				break;
			case "walking":
				sprite_index = spBoltmanWalkC;
				break;
			case "attacking":
				sprite_index = spBoltmanAttackC;
				break;
			case "hit":
				sprite_index = spBoltmanHitC;
				break;
			case "dying":
				sprite_index = spBoltmanDieC;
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
				sprite_index = spBoltmanIdleU;
				break;
			case "walking":
				sprite_index = spBoltmanWalkU;
				break;
			case "attacking":
				sprite_index = spBoltmanAttackU;
				break;
			case "hit":
				sprite_index = spBoltmanHitU;
				break;
			case "dying":
				sprite_index = spBoltmanDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spBoltmanIdleCU;
				break;
			case "walking":
				sprite_index = spBoltmanWalkCU;
				break;
			case "attacking":
				sprite_index = spBoltmanAttackCU;
				break;
			case "hit":
				sprite_index = spBoltmanHitCU;
				break;
			case "dying":
				sprite_index = spBoltmanDieCU;
				break;
		}	
	}
}
