/// @desc
if inst_561EFDF9_4.p1Occupy == true
{
	with (inst_561EFDF9_4.occupying)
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
else if inst_2DF81922_4.p1Occupy == true
{
	with (inst_2DF81922_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_57435D5C_4.p1Occupy == true
{
	with (inst_57435D5C_4.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }