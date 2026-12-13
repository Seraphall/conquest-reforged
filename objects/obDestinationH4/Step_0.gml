/// @desc
event_inherited();
LHV = MHV - HV;
if LHV > 1 { LHV = 1; }

if HV <= 0 && dead == false
{
	dead = true;
	if obPlayer1Base.HV == 1
	{
		if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
	}
	obGameMaster.mission = "H5";
	scMatchEnd("P1", "objective", "gameover"); //(H5 isn't ready: the game over screen for now, then "H5" here)
}

//Its spawns and the enemy turn are run by the campaign director (see scCampaign)