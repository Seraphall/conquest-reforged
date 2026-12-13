//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSlasherIdle;
				break;
			case "walking":
				sprite_index = spSlasherWalk;
				break;
			case "attacking":
				sprite_index = spSlasherAttack;
				break;
			case "hit":
				sprite_index = spSlasherHit;
				break;
			case "dying":
				sprite_index = spSlasherDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSlasherIdleC;
				break;
			case "walking":
				sprite_index = spSlasherWalkC;
				break;
			case "attacking":
				sprite_index = spSlasherAttackC;
				break;
			case "hit":
				sprite_index = spSlasherHitC;
				break;
			case "dying":
				sprite_index = spSlasherDieC;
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
				sprite_index = spSlasherIdleU;
				break;
			case "walking":
				sprite_index = spSlasherWalkU;
				break;
			case "attacking":
				sprite_index = spSlasherAttackU;
				break;
			case "hit":
				sprite_index = spSlasherHitU;
				break;
			case "dying":
				sprite_index = spSlasherDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSlasherIdleCU;
				break;
			case "walking":
				sprite_index = spSlasherWalkCU;
				break;
			case "attacking":
				sprite_index = spSlasherAttackCU;
				break;
			case "hit":
				sprite_index = spSlasherHitCU;
				break;
			case "dying":
				sprite_index = spSlasherDieCU;
				break;
		}	
	}
}
