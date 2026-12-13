//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spBansheeIdle;
		break;
	case "walking":
		sprite_index = spBansheeWalk;
		break;
	case "attacking":
		sprite_index = spBansheeAttack;
		break;
	case "hit":
		sprite_index = spBansheeHit;
		break;
	case "dying":
		sprite_index = spBansheeDie;
		break;
}