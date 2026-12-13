//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSlitherfangIdle;
				break;
			case "walking":
				sprite_index = spSlitherfangWalk;
				break;
			case "attacking":
				sprite_index = spSlitherfangAttack;
				break;
			case "hit":
				sprite_index = spSlitherfangHit;
				break;
			case "dying":
				sprite_index = spSlitherfangDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSlitherfangIdleC;
				break;
			case "walking":
				sprite_index = spSlitherfangWalkC;
				break;
			case "attacking":
				sprite_index = spSlitherfangAttackC;
				break;
			case "hit":
				sprite_index = spSlitherfangHitC;
				break;
			case "dying":
				sprite_index = spSlitherfangDieC;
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
				sprite_index = spSlitherfangIdleU;
				break;
			case "walking":
				sprite_index = spSlitherfangWalkU;
				break;
			case "attacking":
				sprite_index = spSlitherfangAttackU;
				break;
			case "hit":
				sprite_index = spSlitherfangHitU;
				break;
			case "dying":
				sprite_index = spSlitherfangDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSlitherfangIdleCU;
				break;
			case "walking":
				sprite_index = spSlitherfangWalkCU;
				break;
			case "attacking":
				sprite_index = spSlitherfangAttackCU;
				break;
			case "hit":
				sprite_index = spSlitherfangHitCU;
				break;
			case "dying":
				sprite_index = spSlitherfangDieCU;
				break;
		}
	}
}
