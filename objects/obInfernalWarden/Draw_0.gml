//Draw State
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spInfernalWardenIdle;
		break;
	case "walking": //(moves like the Daemon: it blinks to the tile and plays its walk once)
		sprite_index = spInfernalWardenWalk;
		if moving == true { image_index = 0; }
		if image_index == 4 { state = "idle"; }
		x = destX;
		y = destY;
		moving = false;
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