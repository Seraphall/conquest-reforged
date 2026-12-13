/// End-turn buttons (obButtonL for Player 1, obButtonR for Player 2)

/// End _player's turn and hand it to the other player. Replaces the two copies in
/// obButtonL / obButtonR Left Pressed, which had drifted: P2's copy unlocked the
/// achievement "RICHY RICH" (with a space) instead of "RICHY_RICH", so it never unlocked
/// for Player 2, and checked object_exists(obSelector), which is always true.
function scEndTurn(_player)
{
	if obGameMaster.turnNumber >= 1 && obGameMaster.activePlayer == _player
	{
		//Turn-end sound, and fade the music over to the other player's theme
		if _player == obPlayer1 { sfx(snP1TurnEnd); obJukebox.alarm[0] = 1; }
		else { sfx(snP2TurnEnd); obJukebox.alarm[1] = 1; }
		if obGameMaster.activePlayer.selectedUnit != noone
		{
			obGameMaster.activePlayer.selectedUnit.selected = false;
			obGameMaster.activePlayer.selectedUnit = noone;
		}
		obGameMaster.activePlayer.deployingUnit = "none";
		obGameMaster.deployment = false;
		if obGameMaster.activePlayer.selecting == true
		{
			obGameMaster.activePlayer.selecting = false;
			if instance_exists(obSelector)
			{
				instance_destroy(obSelector);	
			}
		}
		if _player.enAv == 10 && obGameMaster.gameType == "MP"
		{
			if 	!steam_get_achievement("RICHY_RICH") steam_set_achievement("RICHY_RICH");
		}
		obGameMaster.activePlayer = (_player == obPlayer1) ? obPlayer2 : obPlayer1;
		//Local hot-seat: cover the board until the next player is ready
		if obGameMaster.gameType == "MP" && obGameMaster.localPlayer == noone && obGameMaster.handoffOn 
		{
			obGameMaster.handoff = true;
			obGameMaster.handoffReady = false;
		}
		obGameMaster.alarm[0] = 6;
		if instance_exists(obTileChaos) { obTileChaos.alarm[1] = 6; }
		if instance_exists(obTileChaosC) { obTileChaosC.alarm[1] = 6; }
		if instance_exists(obAbsoluteUnit)
		{
			with (obAbsoluteUnit) 
			{ 
				scUnitReset();
			}
		}
		if _player == obPlayer1 && instance_exists(obNPC) { obNPC.counter = 0; }
	}
}

/// Draw an end-turn button: the player's turn count, and "End Turn" while it's their turn
function scEndTurnButtonDraw(_player)
{
	if obGameMaster.activePlayer == _player { image_index = 0; }
	else { image_index = 1; }
	if obGameMaster.turnNumber > 0
	{
		draw_self();
		draw_set_font(fnAudioButtons2);
		draw_set_valign(fa_top);
		draw_text(x, y - 10, _player.turnCount);
		if obGameMaster.activePlayer == _player 
		{ 
			switch (obGameMaster.lang)
			{
				case "english":
					draw_set_font(fnAudioButtons2);
					draw_text(x - 75, y - 10, "End");
					draw_text(x + 75, y - 10, "Turn");
				break;
				
				case "brazilian":
					draw_set_font(fnAudioButtons2);
					draw_text_transformed(x - 75, y - 10, "Encerrar", 0.75, 0.75, 0);
					draw_text_transformed(x + 75, y - 10, "Turno", 0.75, 0.75, 0);
				break;
			}
		}
	}
}