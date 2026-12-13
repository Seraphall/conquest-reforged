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
	//scLevelCleanUp();
	obGameMaster.mission = "H5";
	if audio_is_playing(obJukebox.p1theme) { audio_stop_sound(obJukebox.p1theme); }
	obEndMaster.winner = "P1";
	room_goto(rmGameOver); //room_goto(rmMission);
}

//Its spawns and the enemy turn are run by the campaign director (see scCampaign)