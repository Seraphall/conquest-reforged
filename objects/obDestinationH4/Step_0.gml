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

if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	switch (turnCounter)
	{
		case 0:
			alarm[1] = 1;
		break;
		
		case 1:
			alarm[2] = 1;
		break;
		
		case 2:
			alarm[3] = 1;
		break;
		
		case 3:
			alarm[4] = 1;
		break;
		
		case 4:
			alarm[5] = 1;
		break;
		
		case 5:
			alarm[6] = 1;
		break;
		
		case 6:
			alarm[7] = 1;
		break;
	}
	obNPCTurnTracker.alarm[0] = 30;
}