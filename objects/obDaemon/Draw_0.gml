//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDaemonIdle;
				break;
			case "walking":
				sprite_index = spDaemonWalk;
				if moving == true { image_index = 0; }
				if image_index == 4 { state = "idle"; }
				x = destX;
				y = destY;
				moving = false;
				break;
			case "attacking":
				sprite_index = spDaemonAttack;
				break;
			case "hit":
				sprite_index = spDaemonHit;
				break;
			case "dying":
				sprite_index = spDaemonDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDaemonIdleC;
				break;
			case "walking":
				sprite_index = spDaemonWalkC;
				if moving == true { image_index = 0; }
				if image_index == 4 { state = "idle"; }
				x = destX;
				y = destY;
				moving = false;
				break;
			case "attacking":
				sprite_index = spDaemonAttackC;
				break;
			case "hit":
				sprite_index = spDaemonHitC;
				break;
			case "dying":
				sprite_index = spDaemonDieC;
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
				sprite_index = spDaemonIdleU;
				break;
			case "walking":
				sprite_index = spDaemonWalkU;
				if moving == true { image_index = 0; }
				if image_index == 4 { state = "idle"; }
				x = destX;
				y = destY;
				moving = false;
				break;
			case "attacking":
				sprite_index = spDaemonAttackU;
				break;
			case "hit":
				sprite_index = spDaemonHitU;
				break;
			case "dying":
				sprite_index = spDaemonDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spDaemonIdleCU;
				break;
			case "walking":
				sprite_index = spDaemonWalkCU;
				if moving == true { image_index = 0; }
				if image_index == 4 { state = "idle"; }
				x = destX;
				y = destY;
				moving = false;
				break;
			case "attacking":
				sprite_index = spDaemonAttackCU;
				break;
			case "hit":
				sprite_index = spDaemonHitCU;
				break;
			case "dying":
				sprite_index = spDaemonDieCU;
				break;
		}	
	}
}
