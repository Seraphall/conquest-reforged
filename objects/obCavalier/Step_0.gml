event_inherited();
if pController.T2AUp == true && upTrig == false && nu == true
{
	upTrig = true;
	pController.T2AUp = false;
	maxMoves += 1;
	if moves == 0 { moves = 1; }
	else if moves == 1 { moves = 2; }
	else if moves == 2 { moves = 3; }
}

if nu == true { nu = false; }