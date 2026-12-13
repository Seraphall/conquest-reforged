//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spVoranthosIdle;
		break;
	case "walking":
		sprite_index = spVoranthosWalk;
		break;
	case "attacking":
		sprite_index = spVoranthosAttack;
		break;
	case "hit":
		sprite_index = spVoranthosHit;
		break;
	case "dying":
		sprite_index = spVoranthosDie;
		break;
}