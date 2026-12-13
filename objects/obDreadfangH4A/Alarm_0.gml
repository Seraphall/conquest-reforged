/// @desc
if inst_2DF81922_4.p1Occupy == true
{
	with (inst_2DF81922_4.occupying)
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
else if inst_7014955F_4.p1Occupy == true
{
	with (inst_7014955F_4.occupying)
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
else if inst_362FEA58_4.p1Occupy == true
{
	with (inst_362FEA58_4.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }