//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spMegaWurmIdle;
		break;
	case "walking":
		sprite_index = spMegaWurmWalk;
		break;
	case "attacking":
		sprite_index = spMegaWurmAttack;
		break;
	case "hit":
		sprite_index = spMegaWurmHit;
		break;
	case "dying":
		sprite_index = spMegaWurmDie;
		break;
}
