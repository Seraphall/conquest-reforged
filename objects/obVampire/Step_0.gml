event_inherited();
if pController.T3BUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T3BUp = false;
	vampirism = true;
}

if nu == true { nu = false; }

if moving == true 
{ 
	state = "transforming";
	moving = false;
}