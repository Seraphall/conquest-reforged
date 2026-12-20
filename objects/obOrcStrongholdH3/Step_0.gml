/// @desc
event_inherited();
LHV = MHV - HV;
if LHV > 5 { LHV = 5; }

if HV <= 0 && dead == false
{
	dead = true;
	if instance_exists(obPlayer1Base) && obPlayer1Base.HV == 1 //(H3 has no base now)
	{
		if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
	}
	scMatchEnd("P1", "objective", "H4"); //it falls, the banner, then the next briefing
}

//Its spawns and the enemy turn are run by the campaign director (see scCampaign)