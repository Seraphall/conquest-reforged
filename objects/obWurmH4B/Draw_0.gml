//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWurmIdle;
				break;
			case "walking":
				sprite_index = spWurmWalk;
				break;
			case "attacking":
				sprite_index = spWurmAttack;
				break;
			case "hit":
				sprite_index = spWurmHit;
				break;
			case "dying":
				sprite_index = spWurmDie;
				break;
		}
	}
	else
	{
				switch (state)
		{
			case "idle":
				sprite_index = spWurmIdleC;
				break;
			case "walking":
				sprite_index = spWurmWalkC;
				break;
			case "attacking":
				sprite_index = spWurmAttackC;
				break;
			case "hit":
				sprite_index = spWurmHitC;
				break;
			case "dying":
				sprite_index = spWurmDieC;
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
				sprite_index = spWurmIdleU;
				break;
			case "walking":
				sprite_index = spWurmWalkU;
				break;
			case "attacking":
				sprite_index = spWurmAttackU;
				break;
			case "hit":
				sprite_index = spWurmHitU;
				break;
			case "dying":
				sprite_index = spWurmDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWurmIdleCU;
				break;
			case "walking":
				sprite_index = spWurmWalkCU;
				break;
			case "attacking":
				sprite_index = spWurmAttackCU;
				break;
			case "hit":
				sprite_index = spWurmHitCU;
				break;
			case "dying":
				sprite_index = spWurmDieCU;
				break;
		}	
	}
}
