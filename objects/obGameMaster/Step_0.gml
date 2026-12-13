///@desc Track/Set Parameters
steam_update();

//Quit/Restart confirmation: Y (or S for "Sim") / Enter confirms, N / Escape cancels
if confirmAction != "none"
{
	if keyboard_check_pressed(ord("Y")) || keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_enter)
	{
		var _action = confirmAction;
		confirmAction = "none";
		if _action == "quit" { game_end(); }
		else if _action == "restart" { scRestartGame(); }
	}
	else if keyboard_check_pressed(ord("N")) || keyboard_check_pressed(vk_escape)
	{
		confirmAction = "none";
	}
}

//Track Current Room
if room != rmInfoScreen && room != rmOptions && room != rmCredits
{
	gmRoom = room;	
}

//Unlock Tier Upgrades
if upgradesOn == true
{
	if turnNumber >= 15 { t1Up = true; }

	if turnNumber >= 19 { t2Up = true; }

	if turnNumber >= 23 { t3Up = true; }
}

//If Turn Limit is enabled and the turn has been reached, end the game
if limitTurns == true
{
	if turnNumber == turnLimit + 1 && limitTrig == false
	{ 
		limitTrig = true;
		room_goto(rmGameOver); 
	}
}

//If Sudden Death is enabled and the turn has been reached, activate Sudden Death
if suddenDeath == true
{
	if turnNumber == suddenTurn && suddenTrig == false
	{
		suddenTrig = true;
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSuddenDeath, false, 0); }
		obPlayer1Base.HV = 1;
		obPlayer1Base.MHV = 1;
		obPlayer2Base.HV = 1;
		obPlayer2Base.MHV = 1;
	}
}
		

//Set the volume
audio_emitter_gain(global.SfxEmitter, sfxVol);
audio_emitter_gain(global.BgmEmitter, bgmVol);