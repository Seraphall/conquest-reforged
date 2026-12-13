event_inherited();
if pController.T2BUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T2BUp = false;
	doubleStrike = true;
	attacks += 1;
}

if nu == true { nu = false; }