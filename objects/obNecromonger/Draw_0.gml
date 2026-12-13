//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spNecromongerIdle;
		break;
	case "walking":
		sprite_index = spNecromongerWalk;
		break;
	case "attacking":
		sprite_index = spNecromongerAttack;
		break;
	case "hit":
		sprite_index = spNecromongerHit;
		break;
	case "dying":
		sprite_index = spNecromongerDie;
		break;
}