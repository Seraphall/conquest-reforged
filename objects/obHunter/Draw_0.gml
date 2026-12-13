//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHunterIdle;
				break;
			case "walking":
				sprite_index = spHunterWalk;
				break;
			case "attacking":
				sprite_index = spHunterAttack;
				break;
			case "hit":
				sprite_index = spHunterHit;
				break;
			case "dying":
				sprite_index = spHunterDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHunterIdleC;
				break;
			case "walking":
				sprite_index = spHunterWalkC;
				break;
			case "attacking":
				sprite_index = spHunterAttackC;
				break;
			case "hit":
				sprite_index = spHunterHitC;
				break;
			case "dying":
				sprite_index = spHunterDieC;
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
				sprite_index = spHunterIdleU;
				break;
			case "walking":
				sprite_index = spHunterWalkU;
				break;
			case "attacking":
				sprite_index = spHunterAttackU;
				break;
			case "hit":
				sprite_index = spHunterHitU;
				break;
			case "dying":
				sprite_index = spHunterDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHunterIdleCU;
				break;
			case "walking":
				sprite_index = spHunterWalkCU;
				break;
			case "attacking":
				sprite_index = spHunterAttackCU;
				break;
			case "hit":
				sprite_index = spHunterHitCU;
				break;
			case "dying":
				sprite_index = spHunterDieCU;
				break;
		}	
	}
}
