event_inherited();
if pController.T1BUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T1BUp = false;
	armored = true;
}

if nu == true { nu = false; }