//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spImpIdle;
				break;
			case "walking":
				sprite_index = spImpWalk;
				break;
			case "attacking":
				sprite_index = spImpAttack;
				break;
			case "hit":
				sprite_index = spImpHit;
				break;
			case "dying":
				sprite_index = spImpDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spImpIdleC;
				break;
			case "walking":
				sprite_index = spImpWalkC;
				break;
			case "attacking":
				sprite_index = spImpAttackC;
				break;
			case "hit":
				sprite_index = spImpHitC;
				break;
			case "dying":
				sprite_index = spImpDieC;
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
				sprite_index = spImpIdleU;
				break;
			case "walking":
				sprite_index = spImpWalkU;
				break;
			case "attacking":
				sprite_index = spImpAttackU;
				break;
			case "hit":
				sprite_index = spImpHitU;
				break;
			case "dying":
				sprite_index = spImpDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spImpIdleCU;
				break;
			case "walking":
				sprite_index = spImpWalkCU;
				break;
			case "attacking":
				sprite_index = spImpAttackCU;
				break;
			case "hit":
				sprite_index = spImpHitCU;
				break;
			case "dying":
				sprite_index = spImpDieCU;
				break;
		}	
	}
}
