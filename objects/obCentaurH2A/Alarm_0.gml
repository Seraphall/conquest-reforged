/// @desc
if inst_4062A36D_2.p1Occupy == true
{
	with (inst_4062A36D_2.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_28DCD0AE_2.p1Occupy == true
{
	with (inst_28DCD0AE_2.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_25CDEB1E_2.p1Occupy == true
{
	with (inst_25CDEB1E_2.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_2004A3BA_1.p1Occupy == true
{
	with (inst_2004A3BA_1.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }