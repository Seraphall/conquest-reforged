/// @desc
if inst_25CDEB1E_4.p2Occupy == true && inst_25CDEB1E_4.occupying.BHV != inst_25CDEB1E_4.occupying.MHV
{
	with (inst_25CDEB1E_4.occupying)
	{
		scHealNPC(other.Tier, other.id);
	}
}
else if inst_25CDEB1E_4.p1Occupy == true
{
	with (inst_25CDEB1E_4.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_4B092FA8_4.p1Occupy == true
{
	with (inst_4B092FA8_4.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_5A7A8F4C_2_4.p1Occupy == true
{
	with (inst_5A7A8F4C_2_4.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_57435D5C_4.p1Occupy == true
{
	with (inst_57435D5C_4.occupying)
	{
		scAttack(other.id);
	}	
}
else { obNPCTurnTracker.alarm[0] = 10; }