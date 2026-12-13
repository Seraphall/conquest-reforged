//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spRyeliusIdle;
		break;
	case "walking":
		sprite_index = spRyeliusWalk;
		break;
	case "attacking":
		sprite_index = spRyeliusAttack;
		break;
	case "hit":
		sprite_index = spRyeliusHit;
		break;
	case "dying":
		sprite_index = spRyeliusDie;
		break;
}
