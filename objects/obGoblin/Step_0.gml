event_inherited();
if pController.T1AUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T1AUp = false;
	doubleStrike = true;
	attacks += 1;
}

if nu == true { nu = false; }