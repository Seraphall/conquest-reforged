//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSwordsmanIdle;
				break;
			case "walking":
				sprite_index = spSwordsmanWalk;
				break;
			case "attacking":
				sprite_index = spSwordsmanAttack;
				break;
			case "hit":
				sprite_index = spSwordsmanHit;
				break;
			case "dying":
				sprite_index = spSwordsmanDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSwordsmanIdleC;
				break;
			case "walking":
				sprite_index = spSwordsmanWalkC;
				break;
			case "attacking":
				sprite_index = spSwordsmanAttackC;
				break;
			case "hit":
				sprite_index = spSwordsmanHitC;
				break;
			case "dying":
				sprite_index = spSwordsmanDieC;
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
				sprite_index = spSwordsmanIdleU;
				break;
			case "walking":
				sprite_index = spSwordsmanWalkU;
				break;
			case "attacking":
				sprite_index = spSwordsmanAttackU;
				break;
			case "hit":
				sprite_index = spSwordsmanHitU;
				break;
			case "dying":
				sprite_index = spSwordsmanDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSwordsmanIdleCU;
				break;
			case "walking":
				sprite_index = spSwordsmanWalkCU;
				break;
			case "attacking":
				sprite_index = spSwordsmanAttackCU;
				break;
			case "hit":
				sprite_index = spSwordsmanHitCU;
				break;
			case "dying":
				sprite_index = spSwordsmanDieCU;
				break;
		}	
	}
}
