/// @desc
if inst_28DCD0AE_2.p2Occupy == true && inst_28DCD0AE_2.occupying.BHV != inst_28DCD0AE_2.occupying.MHV
{
	with (inst_28DCD0AE_2.occupying)
	{
		scHealNPC(other.Tier, other.id);
	}
}
else if inst_28DCD0AE_2.p1Occupy == true
{
	with (inst_28DCD0AE_2.occupying)
	{
		scAttack(other.id);
	}	
}
else { obNPCTurnTracker.alarm[0] = 10; }