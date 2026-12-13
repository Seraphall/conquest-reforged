/// @desc
if inst_59A5F08A_4_2_4.p1Occupy == true
{
	with (inst_59A5F08A_4_2_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_4E865AA9_4_4.p1Occupy == true
{
	with (inst_4E865AA9_4_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_2CBF7A0F_2_4.p1Occupy == true
{
	with (inst_2CBF7A0F_2_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_4430DB43_4_4.p1Occupy == true
{
	with (inst_4430DB43_4_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_27A7AC75_2_4.p1Occupy == true
{
	with (inst_27A7AC75_2_4.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }