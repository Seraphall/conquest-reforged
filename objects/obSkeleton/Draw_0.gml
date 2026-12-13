//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSkeletonIdle;
				break;
			case "walking":
				sprite_index = spSkeletonWalk;
				break;
			case "attacking":
				sprite_index = spSkeletonAttack;
				break;
			case "hit":
				sprite_index = spSkeletonHit;
				break;
			case "dying":
				sprite_index = spSkeletonDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSkeletonIdleC;
				break;
			case "walking":
				sprite_index = spSkeletonWalkC;
				break;
			case "attacking":
				sprite_index = spSkeletonAttackC;
				break;
			case "hit":
				sprite_index = spSkeletonHitC;
				break;
			case "dying":
				sprite_index = spSkeletonDieC;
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
				sprite_index = spSkeletonIdleU;
				break;
			case "walking":
				sprite_index = spSkeletonWalkU;
				break;
			case "attacking":
				sprite_index = spSkeletonAttackU;
				break;
			case "hit":
				sprite_index = spSkeletonHitU;
				break;
			case "dying":
				sprite_index = spSkeletonDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spSkeletonIdleCU;
				break;
			case "walking":
				sprite_index = spSkeletonWalkCU;
				break;
			case "attacking":
				sprite_index = spSkeletonAttackCU;
				break;
			case "hit":
				sprite_index = spSkeletonHitCU;
				break;
			case "dying":
				sprite_index = spSkeletonDieCU;
				break;
		}	
	}
}
