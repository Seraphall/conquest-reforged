//if facing == 1 { image_xscale = -1; }
draw_self();

if obGameMaster.turnNumber == 0
{
	draw_sprite(spHealthIcon, 0, x - 10, y);
	draw_sprite(spAttackIcon, 0, x + 10, y);
}