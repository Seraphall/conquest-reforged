LHV = MHV - HV;
if LHV > 10 { LHV = 10; }
if HV <= 0 && dead == false
{
	dead = true;
	obEndMaster.winner = "P2";
	if instance_exists(obPlayer2Base)
	{
		if obPlayer2Base.HV == 1
		{
			if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
		}
	}
	room_goto(rmGameOver);
}