event_inherited();
if pController.T2AUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T2AUp = false;
	doubleStrike = true;
	attacks += 1;
}

if nu == true { nu = false; }