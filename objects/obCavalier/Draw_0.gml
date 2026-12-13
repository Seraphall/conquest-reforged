//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spCavalierIdle;
				break;
			case "walking":
				sprite_index = spCavalierWalk;
				break;
			case "attacking":
				sprite_index = spCavalierAttack;
				break;
			case "hit":
				sprite_index = spCavalierHit;
				break;
			case "dying":
				sprite_index = spCavalierDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spCavalierIdleC;
				break;
			case "walking":
				sprite_index = spCavalierWalkC;
				break;
			case "attacking":
				sprite_index = spCavalierAttackC;
				break;
			case "hit":
				sprite_index = spCavalierHitC;
				break;
			case "dying":
				sprite_index = spCavalierDieC;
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
				sprite_index = spCavalierIdleU;
				break;
			case "walking":
				sprite_index = spCavalierWalkU;
				break;
			case "attacking":
				sprite_index = spCavalierAttackU;
				break;
			case "hit":
				sprite_index = spCavalierHitU;
				break;
			case "dying":
				sprite_index = spCavalierDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spCavalierIdleCU;
				break;
			case "walking":
				sprite_index = spCavalierWalkCU;
				break;
			case "attacking":
				sprite_index = spCavalierAttackCU;
				break;
			case "hit":
				sprite_index = spCavalierHitCU;
				break;
			case "dying":
				sprite_index = spCavalierDieCU;
				break;
		}	
	}
}
