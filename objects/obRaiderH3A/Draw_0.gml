//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWolfRiderIdle;
				break;
			case "walking":
				sprite_index = spWolfRiderWalk;
				break;
			case "attacking":
				sprite_index = spWolfRiderAttack;
				break;
			case "hit":
				sprite_index = spWolfRiderHit;
				break;
			case "dying":
				sprite_index = spWolfRiderDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWolfRiderIdleC;
				break;
			case "walking":
				sprite_index = spWolfRiderWalkC;
				break;
			case "attacking":
				sprite_index = spWolfRiderAttackC;
				break;
			case "hit":
				sprite_index = spWolfRiderHitC;
				break;
			case "dying":
				sprite_index = spWolfRiderDieC;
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
				sprite_index = spWolfRiderIdleU;
				break;
			case "walking":
				sprite_index = spWolfRiderWalkU;
				break;
			case "attacking":
				sprite_index = spWolfRiderAttackU;
				break;
			case "hit":
				sprite_index = spWolfRiderHitU;
				break;
			case "dying":
				sprite_index = spWolfRiderDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spWolfRiderIdleCU;
				break;
			case "walking":
				sprite_index = spWolfRiderWalkCU;
				break;
			case "attacking":
				sprite_index = spWolfRiderAttackCU;
				break;
			case "hit":
				sprite_index = spWolfRiderHitCU;
				break;
			case "dying":
				sprite_index = spWolfRiderDieCU;
				break;
		}	
	}
}
