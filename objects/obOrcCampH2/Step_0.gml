/// @desc
event_inherited();
LHV = MHV - HV;
if LHV > 3 { LHV = 3; }

if HV <= 0 && dead == false
{
	dead = true;
	if dead == true && obOrcBarracksH2.dead == true
	{
		if obPlayer1Base.HV == 1
		{
			if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
		}
		scLevelCleanUp();
		obGameMaster.mission = "H3";
		if audio_is_playing(obJukebox.p1theme) { audio_stop_sound(obJukebox.p1theme); }
		room_goto(rmMission);
	}
}

//Its spawns and the enemy turn are run by the campaign director (see scCampaign)