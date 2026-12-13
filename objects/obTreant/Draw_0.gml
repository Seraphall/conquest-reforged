//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTreantIdle;
				break;
			case "walking":
				sprite_index = spTreantWalk;
				break;
			case "attacking":
				sprite_index = spTreantAttack;
				break;
			case "hit":
				sprite_index = spTreantHit;
				break;
			case "dying":
				sprite_index = spTreantDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTreantIdleC;
				break;
			case "walking":
				sprite_index = spTreantWalkC;
				break;
			case "attacking":
				sprite_index = spTreantAttackC;
				break;
			case "hit":
				sprite_index = spTreantHitC;
				break;
			case "dying":
				sprite_index = spTreantDieC;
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
				sprite_index = spTreantIdleU;
				break;
			case "walking":
				sprite_index = spTreantWalkU;
				break;
			case "attacking":
				sprite_index = spTreantAttackU;
				break;
			case "hit":
				sprite_index = spTreantHitU;
				break;
			case "dying":
				sprite_index = spTreantDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spTreantIdleCU;
				break;
			case "walking":
				sprite_index = spTreantWalkCU;
				break;
			case "attacking":
				sprite_index = spTreantAttackCU;
				break;
			case "hit":
				sprite_index = spTreantHitCU;
				break;
			case "dying":
				sprite_index = spTreantDieCU;
				break;
		}	
	}
}