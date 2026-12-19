//Draw State
event_inherited();
if upTrig == false
{
	if commander == false
	{
		switch (state)
		{
			case "idle":
				sprite_index = spVampireIdle;
				break;
			case "transforming":
				sprite_index = spVampireSpecial;
				if image_index == 4 && image_speed == 1 { state = "walking"; }
				else if image_index <= 1 && image_speed == -1
				{
					state = "idle";
					image_speed = 1;
				}
				break;
			case "walking":
				sprite_index = spVampireWalk;
				break;
			case "attacking":
				sprite_index = spVampireAttack;
				break;
			case "hit":
				sprite_index = spVampireHit;
				break;
			case "dying":
				sprite_index = spVampireDie;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spVampireIdleC;
				break;
			case "transforming":
				sprite_index = spVampireSpecialC;
				if image_index == 4 && image_speed == 1 { state = "walking"; }
				else if image_index <= 1 && image_speed == -1
				{
					state = "idle";
					image_speed = 1;
				}
				break;
			case "walking":
				sprite_index = spVampireWalkC;
				break;
			case "attacking":
				sprite_index = spVampireAttackC;
				break;
			case "hit":
				sprite_index = spVampireHitC;
				break;
			case "dying":
				sprite_index = spVampireDieC;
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
				sprite_index = spVampireIdleU;
				break;
			case "transforming":
				sprite_index = spVampireSpecialU;
				if image_index == 4 && image_speed == 1 { state = "walking"; }
				else if image_index <= 1 && image_speed == -1
				{
					state = "idle";
					image_speed = 1;
				}
				break;
			case "walking":
				sprite_index = spVampireWalkU;
				break;
			case "attacking":
				sprite_index = spVampireAttackU;
				break;
			case "hit":
				sprite_index = spVampireHitU;
				break;
			case "dying":
				sprite_index = spVampireDieU;
				break;
		}
	}
	else
	{
		switch (state)
		{
			case "idle":
				sprite_index = spVampireIdleCU;
				break;
			case "transforming":
				sprite_index = spVampireSpecialCU;
				if image_index == 4 && image_speed == 1 { state = "walking"; }
				else if image_index <= 1 && image_speed == -1
				{
					state = "idle";
					image_speed = 1;
				}
				break;
			case "walking":
				sprite_index = spVampireWalkCU;
				break;
			case "attacking":
				sprite_index = spVampireAttackCU;
				break;
			case "hit":
				sprite_index = spVampireHitCU;
				break;
			case "dying":
				sprite_index = spVampireDieCU;
				break;
		}	
	}
}
