/// @desc
event_inherited();
LHV = MHV - HV;
if LHV > 3 { LHV = 3; }

if HV <= 0 && dead == false
{
	dead = true;
	if dead == true && obOrcCampH2.dead == true
	{
		if obPlayer1Base.HV == 1
		{
			if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
		}
		obPlayer1.turnCount = 0;
		obPlayer1.T1Count = 0;
		obPlayer1.T2Count = 0;
		obPlayer1.T3Count = 0;
		obPlayer1.enAv = 0;
		obPlayer1.enMa = 0;
		obPlayer1.enTo = 0;
		obGameMaster.turnNumber = 0;
		obGameMaster.mission = "H3";
		if audio_is_playing(obJukebox.p1theme) { audio_stop_sound(obJukebox.p1theme); }
		room_goto(rmMission);
	}
}