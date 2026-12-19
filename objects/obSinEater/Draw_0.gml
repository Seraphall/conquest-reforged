//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spSinEaterIdle;
		break;
	case "walking":
		sprite_index = spSinEaterWalk;
		break;
	case "attacking":
		sprite_index = spSinEaterAttack;
		break;
	case "hit":
		sprite_index = spSinEaterHit;
		break;
	case "dying":
		sprite_index = spSinEaterDie;
		break;
}