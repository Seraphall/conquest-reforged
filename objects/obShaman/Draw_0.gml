//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spShamanIdle;
				break;
			case "walking":
				sprite_index = spShamanWalk;
				break;
			case "attacking":
				sprite_index = spShamanAttack;
				break;
			case "hit":
				sprite_index = spShamanHit;
				break;
			case "dying":
				sprite_index = spShamanDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spShamanIdleC;
				break;
			case "walking":
				sprite_index = spShamanWalkC;
				break;
			case "attacking":
				sprite_index = spShamanAttackC;
				break;
			case "hit":
				sprite_index = spShamanHitC;
				break;
			case "dying":
				sprite_index = spShamanDieC;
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
				sprite_index = spShamanIdleU;
				break;
			case "walking":
				sprite_index = spShamanWalkU;
				break;
			case "attacking":
				sprite_index = spShamanAttackU;
				break;
			case "hit":
				sprite_index = spShamanHitU;
				break;
			case "dying":
				sprite_index = spShamanDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spShamanIdleCU;
				break;
			case "walking":
				sprite_index = spShamanWalkCU;
				break;
			case "attacking":
				sprite_index = spShamanAttackCU;
				break;
			case "hit":
				sprite_index = spShamanHitCU;
				break;
			case "dying":
				sprite_index = spShamanDieCU;
				break;
		}	
	}
}
