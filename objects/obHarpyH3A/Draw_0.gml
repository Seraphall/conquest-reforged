//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHarpyIdle;
				break;
			case "walking":
				sprite_index = spHarpyWalk;
				break;
			case "attacking":
				sprite_index = spHarpyAttack;
				break;
			case "hit":
				sprite_index = spHarpyHit;
				break;
			case "dying":
				sprite_index = spHarpyDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHarpyIdleC;
				break;
			case "walking":
				sprite_index = spHarpyWalkC;
				break;
			case "attacking":
				sprite_index = spHarpyAttackC;
				break;
			case "hit":
				sprite_index = spHarpyHitC;
				break;
			case "dying":
				sprite_index = spHarpyDieC;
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
				sprite_index = spHarpyIdleU;
				break;
			case "walking":
				sprite_index = spHarpyWalkU;
				break;
			case "attacking":
				sprite_index = spHarpyAttackU;
				break;
			case "hit":
				sprite_index = spHarpyHitU;
				break;
			case "dying":
				sprite_index = spHarpyDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spHarpyIdleCU;
				break;
			case "walking":
				sprite_index = spHarpyWalkCU;
				break;
			case "attacking":
				sprite_index = spHarpyAttackCU;
				break;
			case "hit":
				sprite_index = spHarpyHitCU;
				break;
			case "dying":
				sprite_index = spHarpyDieCU;
				break;
		}
	}
}
