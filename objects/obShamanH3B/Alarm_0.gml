/// @desc
if inst_61ACBD50_3.p2Occupy == true && inst_61ACBD50_3.occupying.BHV != inst_61ACBD50_3.occupying.MHV
{
	with (inst_61ACBD50_3.occupying)
	{
		scHealNPC(other.Tier, other.id);
	}
}
else if inst_20ACED5B_3.p2Occupy == true && inst_20ACED5B_3.occupying.BHV != inst_20ACED5B_3.occupying.MHV
{
	with (inst_20ACED5B_3.occupying)
	{
		scHealNPC(other.Tier, other.id);
	}
}
else if inst_61ACBD50_3.p1Occupy == true
{
	with (inst_61ACBD50_3.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_20ACED5B_3.p1Occupy == true
{
	with (inst_20ACED5B_3.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_5787E5E7_3.p1Occupy == true
{
	with (inst_5787E5E7_3.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_57435D5C_3.p1Occupy == true
{
	with (inst_57435D5C_3.occupying)
	{
		scAttack(other.id);
	}	
}
else { obNPCTurnTracker.alarm[0] = 10; }
