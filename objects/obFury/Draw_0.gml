//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spFuryIdle;
		break;
	case "walking":
		sprite_index = spFuryWalk;
		break;
	case "attacking":
		sprite_index = spFuryAttack;
		break;
	case "hit":
		sprite_index = spFuryHit;
		break;
	case "dying":
		sprite_index = spFuryDie;
		break;
}