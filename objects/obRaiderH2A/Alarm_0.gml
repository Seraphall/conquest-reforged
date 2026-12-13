/// @desc
if inst_4062A36D_2.p1Occupy == true
{
	with (inst_4062A36D_2.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_27E2A3A3_2.p1Occupy == true
{
	with (inst_27E2A3A3_2.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }