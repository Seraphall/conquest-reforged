//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spCinderwingIdle;
		break;
	case "walking":
		sprite_index = spCinderwingWalk;
		break;
	case "attacking":
		sprite_index = spCinderwingAttack;
		break;
	case "hit":
		sprite_index = spCinderwingHit;
		break;
	case "dying":
		sprite_index = spCinderwingDie;
		break;
}