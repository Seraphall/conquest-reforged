//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spShooterIdle;
				break;
			case "walking":
				sprite_index = spShooterWalk;
				break;
			case "attacking":
				sprite_index = spShooterAttack;
				break;
			case "hit":
				sprite_index = spShooterHit;
				break;
			case "dying":
				sprite_index = spShooterDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spShooterIdleC;
				break;
			case "walking":
				sprite_index = spShooterWalkC;
				break;
			case "attacking":
				sprite_index = spShooterAttackC;
				break;
			case "hit":
				sprite_index = spShooterHitC;
				break;
			case "dying":
				sprite_index = spShooterDieC;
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
				sprite_index = spShooterIdleU;
				break;
			case "walking":
				sprite_index = spShooterWalkU;
				break;
			case "attacking":
				sprite_index = spShooterAttackU;
				break;
			case "hit":
				sprite_index = spShooterHitU;
				break;
			case "dying":
				sprite_index = spShooterDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spShooterIdleCU;
				break;
			case "walking":
				sprite_index = spShooterWalkCU;
				break;
			case "attacking":
				sprite_index = spShooterAttackCU;
				break;
			case "hit":
				sprite_index = spShooterHitCU;
				break;
			case "dying":
				sprite_index = spShooterDieCU;
				break;
		}	
	}
}
