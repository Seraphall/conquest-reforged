/// @desc
if inst_25CDEB1E_4.p1Occupy == true
{
	with (inst_25CDEB1E_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_4062A36D_4.p1Occupy == true
{
	with (inst_4062A36D_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_FB62D5F_4.p1Occupy == true
{
	with (inst_FB62D5F_4.occupying)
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
else if inst_20ACED5B_4.p1Occupy == true
{
	with (inst_20ACED5B_4.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }