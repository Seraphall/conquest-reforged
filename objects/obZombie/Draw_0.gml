//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spZombieIdle;
				break;
			case "walking":
				sprite_index = spZombieWalk;
				break;
			case "attacking":
				sprite_index = spZombieAttack;
				break;
			case "hit":
				sprite_index = spZombieHit;
				break;
			case "dying":
				sprite_index = spZombieDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spZombieIdleC;
				break;
			case "walking":
				sprite_index = spZombieWalkC;
				break;
			case "attacking":
				sprite_index = spZombieAttackC;
				break;
			case "hit":
				sprite_index = spZombieHitC;
				break;
			case "dying":
				sprite_index = spZombieDieC;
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
				sprite_index = spZombieIdleU;
				break;
			case "walking":
				sprite_index = spZombieWalkU;
				break;
			case "attacking":
				sprite_index = spZombieAttackU;
				break;
			case "hit":
				sprite_index = spZombieHitU;
				break;
			case "dying":
				sprite_index = spZombieDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spZombieIdleCU;
				break;
			case "walking":
				sprite_index = spZombieWalkCU;
				break;
			case "attacking":
				sprite_index = spZombieAttackCU;
				break;
			case "hit":
				sprite_index = spZombieHitCU;
				break;
			case "dying":
				sprite_index = spZombieDieCU;
				break;
		}	
	}
}
