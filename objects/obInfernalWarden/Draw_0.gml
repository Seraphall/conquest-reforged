//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spInfernalWardenIdle;
		break;
	case "walking":
		sprite_index = spInfernalWardenWalk;
		break;
	case "attacking":
		sprite_index = spInfernalWardenAttack;
		break;
	case "hit":
		sprite_index = spInfernalWardenHit;
		break;
	case "dying":
		sprite_index = spInfernalWardenDie;
		break;
}