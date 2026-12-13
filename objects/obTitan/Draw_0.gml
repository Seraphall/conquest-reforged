//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTitanIdle;
				break;
			case "walking":
				sprite_index = spTitanWalk;
				break;
			case "attacking":
				sprite_index = spTitanAttack;
				break;
			case "hit":
				sprite_index = spTitanHit;
				break;
			case "dying":
				sprite_index = spTitanDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTitanIdleC;
				break;
			case "walking":
				sprite_index = spTitanWalkC;
				break;
			case "attacking":
				sprite_index = spTitanAttackC;
				break;
			case "hit":
				sprite_index = spTitanHitC;
				break;
			case "dying":
				sprite_index = spTitanDieC;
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
				sprite_index = spTitanIdleU;
				break;
			case "walking":
				sprite_index = spTitanWalkU;
				break;
			case "attacking":
				sprite_index = spTitanAttackU;
				break;
			case "hit":
				sprite_index = spTitanHitU;
				break;
			case "dying":
				sprite_index = spTitanDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTitanIdleCU;
				break;
			case "walking":
				sprite_index = spTitanWalkCU;
				break;
			case "attacking":
				sprite_index = spTitanAttackCU;
				break;
			case "hit":
				sprite_index = spTitanHitCU;
				break;
			case "dying":
				sprite_index = spTitanDieCU;
				break;
		}	
	}
}
