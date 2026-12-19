//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spMagogIdle;
		break;
	case "walking":
		sprite_index = spMagogWalk;
		break;
	case "attacking":
		sprite_index = spMagogAttack;
		break;
	case "hit":
		sprite_index = spMagogHit;
		break;
	case "dying":
		sprite_index = spMagogDie;
		break;
}