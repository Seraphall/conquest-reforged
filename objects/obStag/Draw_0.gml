//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStagIdle;
				break;
			case "walking":
				sprite_index = spStagWalk;
				break;
			case "attacking":
				sprite_index = spStagAttack;
				break;
			case "hit":
				sprite_index = spStagHit;
				break;
			case "dying":
				sprite_index = spStagDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStagIdleC;
				break;
			case "walking":
				sprite_index = spStagWalkC;
				break;
			case "attacking":
				sprite_index = spStagAttackC;
				break;
			case "hit":
				sprite_index = spStagHitC;
				break;
			case "dying":
				sprite_index = spStagDieC;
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
				sprite_index = spStagIdleU;
				break;
			case "walking":
				sprite_index = spStagWalkU;
				break;
			case "attacking":
				sprite_index = spStagAttackU;
				break;
			case "hit":
				sprite_index = spStagHitU;
				break;
			case "dying":
				sprite_index = spStagDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStagIdleCU;
				break;
			case "walking":
				sprite_index = spStagWalkCU;
				break;
			case "attacking":
				sprite_index = spStagAttackCU;
				break;
			case "hit":
				sprite_index = spStagHitCU;
				break;
			case "dying":
				sprite_index = spStagDieCU;
				break;
		}	
	}
}
