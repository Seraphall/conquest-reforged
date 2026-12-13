/// @desc
if inst_F60CC39_2_4.p1Occupy == true
{
	with (inst_F60CC39_2_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_28DCD0AE_4.p1Occupy == true
{
	with (inst_28DCD0AE_4.occupying)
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
else if inst_3CB812C8_4.p1Occupy == true
{
	with (inst_3CB812C8_4.occupying)
	{
		scAttack(other.id);
	}
}
else if inst_8BC1FAB_4.p1Occupy == true
{
	with (inst_8BC1FAB_4.occupying)
	{
		scAttack(other.id);
	}
}
else { obNPCTurnTracker.alarm[0] = 10; }