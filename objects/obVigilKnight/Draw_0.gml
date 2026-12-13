//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spVigilKnightIdle;
		break;
	case "walking":
		sprite_index = spVigilKnightWalk;
		break;
	case "attacking":
		sprite_index = spVigilKnightAttack;
		break;
	case "hit":
		sprite_index = spVigilKnightHit;
		break;
	case "dying":
		sprite_index = spVigilKnightDie;
		break;
}