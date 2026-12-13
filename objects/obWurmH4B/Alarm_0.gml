/// @desc
if inst_3199C117_3_4_4.p1Occupy == true
{
	with (inst_3199C117_3_4_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_2C5F4268_3_4.p1Occupy == true
{
	with (inst_2C5F4268_3_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_1F9B272B_2_4.p1Occupy == true
{
	with (inst_1F9B272B_2_4.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }