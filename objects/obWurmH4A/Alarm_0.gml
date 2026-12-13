/// @desc
if inst_282E4577_3_4.p1Occupy == true
{
	with (inst_282E4577_3_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_74E0432B_4_4.p1Occupy == true
{
	with (inst_74E0432B_4_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_3199C117_3_4_4.p1Occupy == true
{
	with (inst_3199C117_3_4_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_705135E1_2_4.p1Occupy == true
{
	with (inst_705135E1_2_4.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }