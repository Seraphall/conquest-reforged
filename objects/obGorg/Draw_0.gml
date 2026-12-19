//Draw State (Gorg is always a Commander: one sprite set)
event_inherited();
switch (state)
{
	case "idle":
		sprite_index = spGorgIdle;
		break;
	case "walking":
		sprite_index = spGorgWalk;
		break;
	case "attacking":
		sprite_index = spGorgAttack;
		break;
	case "hit":
		sprite_index = spGorgHit;
		break;
	case "dying":
		sprite_index = spGorgDie;
		break;
}