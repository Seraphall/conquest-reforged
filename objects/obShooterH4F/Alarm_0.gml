/// @desc
if inst_65C334FE_2_4.p1Occupy == true
{
	with (inst_65C334FE_2_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_1DA667C7_4_4.p1Occupy == true
{
	with (inst_1DA667C7_4_4.occupying)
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
else if inst_5A7A8F4C_2_4.p1Occupy == true
{
	with (inst_5A7A8F4C_2_4.occupying)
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
else { obNPCTurnTracker.alarm[0] = 10; }