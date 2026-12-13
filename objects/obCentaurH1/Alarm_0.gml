/// @desc
if 	inst_25CDEB1E_1.p1Occupy == true
{
	with (inst_25CDEB1E_1.occupying)
	{
		if dying == false { scAttack(other.id); }
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }