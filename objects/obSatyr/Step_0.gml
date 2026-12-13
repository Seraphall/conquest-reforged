event_inherited();
if pController.T2BUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T2BUp = false;
	energize = true;
}

if nu == true { nu = false; }