//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spOgreIdle;
				break;
			case "walking":
				sprite_index = spOgreWalk;
				break;
			case "attacking":
				sprite_index = spOgreAttack;
				break;
			case "hit":
				sprite_index = spOgreHit;
				break;
			case "dying":
				sprite_index = spOgreDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spOgreIdleC;
				break;
			case "walking":
				sprite_index = spOgreWalkC;
				break;
			case "attacking":
				sprite_index = spOgreAttackC;
				break;
			case "hit":
				sprite_index = spOgreHitC;
				break;
			case "dying":
				sprite_index = spOgreDieC;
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
				sprite_index = spOgreIdleU;
				break;
			case "walking":
				sprite_index = spOgreWalkU;
				break;
			case "attacking":
				sprite_index = spOgreAttackU;
				break;
			case "hit":
				sprite_index = spOgreHitU;
				break;
			case "dying":
				sprite_index = spOgreDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spOgreIdleCU;
				break;
			case "walking":
				sprite_index = spOgreWalkCU;
				break;
			case "attacking":
				sprite_index = spOgreAttackCU;
				break;
			case "hit":
				sprite_index = spOgreHitCU;
				break;
			case "dying":
				sprite_index = spOgreDieCU;
				break;
		}	
	}
}
