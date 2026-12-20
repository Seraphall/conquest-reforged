///@desc Track/Set Parameters
steam_update();
scGuideStep(); //Guide reference pages: trait sound buttons (see scGuide)

//Online: hide the cursor while this window doesn't have focus (two windows on one PC
//would otherwise both draw it where the shared mouse is)
if localPlayer != noone
{
	var _cursor = window_has_focus() ? cursorSprite : -1;
	if cursor_sprite != _cursor { cursor_sprite = _cursor; }
}
else if cursor_sprite != cursorSprite { cursor_sprite = cursorSprite; }

//Quit/Restart confirmation: Y (or S for "Sim") / Enter confirms, N / Escape cancels
if confirmAction != "none"
{
	if keyboard_check_pressed(ord("Y")) || keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_enter)
	{
		var _action = confirmAction;
		confirmAction = "none";
		if _action == "quit" { scStatsAbandon(); game_end(); }
		else if _action == "restart" { scRestartGame(); }
	}
	else if keyboard_check_pressed(ord("N")) || keyboard_check_pressed(vk_escape)
	{
		confirmAction = "none";
	}
}

//A decided match: let it play out, show the result, move on on a click
scMatchEndStep();

//Hidden: Ctrl+Shift+S exports the match stats (see scStats)
scStatsKeys();

//Debug: W wins the levels that have no objective building to destroy (H5, H6)
scCampaignDebugWin();

//A squad level (no base): your last unit is gone, you lose
scCampaignWipeCheck();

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
		scMatchEnd("none", "turnLimit", "gameover", 30); //short pause, banner, then the game over screen
	}
}

//If Sudden Death is enabled and the turn has been reached, activate Sudden Death
if suddenDeath == true
{
	if turnNumber == suddenTurn && suddenTrig == false
	{
		suddenTrig = true;
		sfx(snSuddenDeath, 0);
		//(a VS setting that stays on into the campaign, where a level may have no base: H7)
		with (obPlayer1Base) { HV = 1; MHV = 1; }
		with (obPlayer2Base) { HV = 1; MHV = 1; }
	}
}
		

//Set the volume
audio_emitter_gain(global.SfxEmitter, sfxVol);
audio_emitter_gain(global.BgmEmitter, bgmVol);

//Handoff screen: wait until the End Turn click is let go before a click can dismiss it
if handoff && !mouse_check_button(mb_left) { handoffReady = true; }

//Fog of war, once per step for the whole board
scFogUpdate();

//vs AI: the bot takes its turn
scAiStep();
//Campaign: the enemy turn in data levels
scCampaignStep();

//Title screen vs AI button
if room == rmTitleScreen && mouse_check_button_pressed(mb_left) && instance_exists(obNet) && obNet.state == "off" && !scMenuLocked()
{
	var _r = scAiButtonRect();
	if point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]) { scAiStart(); }
}

//vs AI faction select: the difficulty button
scAiLevelClick();