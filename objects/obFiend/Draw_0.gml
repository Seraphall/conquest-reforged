//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spFiendIdle;
				break;
			case "walking":
				sprite_index = spFiendWalk;
				break;
			case "attacking":
				sprite_index = spFiendAttack;
				break;
			case "hit":
				sprite_index = spFiendHit;
				break;
			case "dying":
				sprite_index = spFiendDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spFiendIdleC;
				break;
			case "walking":
				sprite_index = spFiendWalkC;
				break;
			case "attacking":
				sprite_index = spFiendAttackC;
				break;
			case "hit":
				sprite_index = spFiendHitC;
				break;
			case "dying":
				sprite_index = spFiendDieC;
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
				sprite_index = spFiendIdleU;
				break;
			case "walking":
				sprite_index = spFiendWalkU;
				break;
			case "attacking":
				sprite_index = spFiendAttackU;
				break;
			case "hit":
				sprite_index = spFiendHitU;
				break;
			case "dying":
				sprite_index = spFiendDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spFiendIdleCU;
				break;
			case "walking":
				sprite_index = spFiendWalkCU;
				break;
			case "attacking":
				sprite_index = spFiendAttackCU;
				break;
			case "hit":
				sprite_index = spFiendHitCU;
				break;
			case "dying":
				sprite_index = spFiendDieCU;
				break;
		}	
	}
}
