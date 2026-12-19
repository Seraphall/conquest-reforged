//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spCerberusIdle;
		break;
	case "walking":
		sprite_index = spCerberusWalk;
		break;
	case "attacking":
		sprite_index = spCerberusAttack;
		break;
	case "hit":
		sprite_index = spCerberusHit;
		break;
	case "dying":
		sprite_index = spCerberusDie;
		break;
}