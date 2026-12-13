///@desc Stop on Tile
if dying == false
{
	x = destX;
	y = destY;
	moving = false;
	if tile != "D" { moved++; }
	speed = 0;
	state = "idle";
}