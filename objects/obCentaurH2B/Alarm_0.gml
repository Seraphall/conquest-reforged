/// @desc
if 	inst_4062A36D_2.p1Occupy == true
{
	with (inst_4062A36D_2.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_7014955F_2.p1Occupy == true
{
	with (inst_7014955F_2.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_5A7A8F4C_2_2.p1Occupy == true
{
	with (inst_5A7A8F4C_2_2.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }