event_inherited();
if pController.T2AUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T2AUp = false;
	energize = true;
}

if nu == true { nu = false; }