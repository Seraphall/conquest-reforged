event_inherited();
if pController.T1CUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T1CUp = false;
	maxMoves += 1;
	if moves == 0 { moves = 1; }
	else if moves == 1 { moves = 2; }
}

if nu == true { nu = false; }