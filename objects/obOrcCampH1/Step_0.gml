/// @desc
event_inherited();
LHV = MHV - HV;
if LHV > 3 { LHV = 3; }

if HV <= 0 && dead == false
{
	dead = true;
	if obPlayer1Base.HV == 1
	{
		if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
	}
	scLevelCleanUp();
	obGameMaster.mission = "H2";
	if audio_is_playing(obJukebox.p1theme) { audio_stop_sound(obJukebox.p1theme); }
	room_goto(rmMission);
}

if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	if turnCounter == 0
	{
		alarm[1] = 1;
	}
	else
	{
		alarm[2] = 1;
	}
	obNPCTurnTracker.alarm[0] = 30;
}