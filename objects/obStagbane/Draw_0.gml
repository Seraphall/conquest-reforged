//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStagSlayerIdle;
				break;
			case "walking":
				sprite_index = spStagSlayerWalk;
				break;
			case "attacking":
				sprite_index = spStagSlayerAttack;
				break;
			case "hit":
				sprite_index = spStagSlayerHit;
				break;
			case "dying":
				sprite_index = spStagSlayerDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStagSlayerIdleC;
				break;
			case "walking":
				sprite_index = spStagSlayerWalkC;
				break;
			case "attacking":
				sprite_index = spStagSlayerAttackC;
				break;
			case "hit":
				sprite_index = spStagSlayerHitC;
				break;
			case "dying":
				sprite_index = spStagSlayerDieC;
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
				sprite_index = spStagSlayerIdleU;
				break;
			case "walking":
				sprite_index = spStagSlayerWalkU;
				break;
			case "attacking":
				sprite_index = spStagSlayerAttackU;
				break;
			case "hit":
				sprite_index = spStagSlayerHitU;
				break;
			case "dying":
				sprite_index = spStagSlayerDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spStagSlayerIdleCU;
				break;
			case "walking":
				sprite_index = spStagSlayerWalkCU;
				break;
			case "attacking":
				sprite_index = spStagSlayerAttackCU;
				break;
			case "hit":
				sprite_index = spStagSlayerHitCU;
				break;
			case "dying":
				sprite_index = spStagSlayerDieCU;
				break;
		}	
	}
}
