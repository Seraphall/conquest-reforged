/// @desc
if inst_2DF81922_4.p2Occupy == true && inst_2DF81922_4.occupying.BHV != inst_2DF81922_4.occupying.MHV
{
	with (inst_2DF81922_4.occupying)
	{
		scHealNPC(other.Tier, other.id);
	}
}
else if inst_2DF81922_4.p1Occupy == true
{
	with (inst_2DF81922_4.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_7DA61B9B_4.p1Occupy == true
{
	with (inst_7DA61B9B_4.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_66EAD4D5_4.p1Occupy == true
{
	with (inst_66EAD4D5_4.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_5787E5E7_4.p1Occupy == true
{
	with (inst_5787E5E7_4.occupying)
	{
		scAttack(other.id);
	}	
}
else if inst_2E0A0DEB_4.p1Occupy == true
{
	with (inst_2E0A0DEB_4.occupying)
	{
		scAttack(other.id);
	}	
}
else { obNPCTurnTracker.alarm[0] = 10; }