event_inherited();
if pController.T3AUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T3AUp = false;
	frenzy = true;
}

if nu == true { nu = false; }

if moving == true
{
	move_towards_point(destX, destY, 0);	
}