//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spPitBruteIdle;
		break;
	case "walking":
		sprite_index = spPitBruteWalk;
		break;
	case "attacking":
		sprite_index = spPitBruteAttack;
		break;
	case "hit":
		sprite_index = spPitBruteHit;
		break;
	case "dying":
		sprite_index = spPitBruteDie;
		break;
}