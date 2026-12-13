//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spRevenantIdle;
		break;
	case "walking":
		sprite_index = spRevenantWalk;
		break;
	case "attacking":
		sprite_index = spRevenantAttack;
		break;
	case "hit":
		sprite_index = spRevenantHit;
		break;
	case "dying":
		sprite_index = spRevenantDie;
		break;
}