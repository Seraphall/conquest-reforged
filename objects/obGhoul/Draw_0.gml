//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spGhoulIdle;
		break;
	case "walking":
		sprite_index = spGhoulWalk;
		break;
	case "attacking":
		sprite_index = spGhoulAttack;
		break;
	case "hit":
		sprite_index = spGhoulHit;
		break;
	case "dying":
		sprite_index = spGhoulDie;
		break;
}