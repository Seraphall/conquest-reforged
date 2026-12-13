switch (sprite)
{
	case 1:
		sprite_index = spBog;
		break;
	case 2:
		sprite_index = spBog2;
		break;
}
//if facing == 1 { image_xscale = -1; }
draw_self();

if obGameMaster.turnNumber == 0
{
	draw_sprite(spMoveIconG, 0, x, y);
}