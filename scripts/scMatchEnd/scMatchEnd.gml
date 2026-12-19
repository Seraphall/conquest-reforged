/// Match and level endings.
///
/// When a match is decided (a base or objective building falls, Ryelius dies, the turn
/// limit is reached) the game no longer jumps straight to the next room. Instead:
///  1. The board keeps running for a moment so the last swing, hit and death play out, and
///     the music fades. Nobody can act: commands, the bot and the campaign director stop.
///  2. The screen dims and the result banner appears (the same art as the game over screen),
///     with the victory music.
///  3. A click (or Enter/Space) moves on: to the game over screen, or for a campaign
///     objective, to the next mission's briefing.
///
/// Online the ending is decided by the same command on both machines, so both start it in
/// lockstep. What follows is presentation only, each player clicks on in their own time.

#macro MATCH_END_FADE 30 //frames for the banner to fade in
#macro MATCH_END_CLICK 45 //frames after the banner before a click moves on

/// Start the ending. _winner "P1", "P2" or "none". _reason as scStatsEnd takes it.
/// _next: "gameover", or a mission ("H2", ...) to brief next. _delay: frames to let the
/// board play out before the banner.
function scMatchEnd(_winner, _reason, _next = "gameover", _delay = 75)
{
	if scMatchEnded() { return; }
	scStatsEnd(_winner, _reason); //match stats: record the end now, not on the next screen
	if instance_exists(obEndMaster) { obEndMaster.winner = _winner; }
	//You defended in a survival level: the banner says "Defender is Victorious"
	obGameMaster.resultDefender = (_winner == "P1" && !is_undefined(scCampaignTurnsLeft()));
	with (obGameMaster)
	{
		matchEnd = { winner: _winner, reason: _reason, next: _next, delay: _delay, t: 0, music: false };
		handoff = false;
		handoffReady = false;
	}
	//Fade the battle music out while the last moments play. The tracks' gains are put back
	//once they stop (scMatchEndMusic), so the next match or mission isn't silent.
	var _fade = [];
	if instance_exists(obJukebox)
	{
		with (obJukebox)
		{
			var _ms = (_delay / 60) * 1000;
			var _tracks = [p1theme, p2theme, currentTrack];
			for (var i = 0; i < 3; i++)
			{
				var _snd = _tracks[i];
				if is_undefined(_snd) || !audio_is_playing(_snd) { continue; }
				array_push(_fade, [_snd, audio_sound_get_gain(_snd)]);
				audio_sound_gain(_snd, 0, _ms);
			}
		}
	}
	obGameMaster.matchEnd.fade = _fade;
}

/// The banner is up: stop the battle music (restoring its gain) and play the victory theme.
function scMatchEndMusic(_e)
{
	_e.music = true;
	for (var i = 0; i < array_length(_e.fade); i++)
	{
		var _f = _e.fade[i];
		audio_stop_sound(_f[0]);
		audio_sound_gain(_f[0], _f[1], 0);
	}
	if instance_exists(obJukebox) && obJukebox.on == true
	{
		//The game over screen keeps this playing (see obJukebox Step)
		audio_play_sound_on(global.BgmEmitter, choose(snVictory, snVictory2), true, 7);
	}
}

/// true from the moment a match is decided until the next room
function scMatchEnded()
{
	return instance_exists(obGameMaster) && is_struct(obGameMaster.matchEnd);
}

/// obGameMaster Step: count the ending along, start the music, and move on on a click.
function scMatchEndStep()
{
	if !scMatchEnded() { return; }
	var _e = obGameMaster.matchEnd;
	_e.t++;
	if _e.t >= _e.delay && !_e.music { scMatchEndMusic(_e); }
	if _e.t < _e.delay + MATCH_END_FADE + MATCH_END_CLICK { return; }
	if obGameMaster.confirmAction != "none" { return; } //the quit/restart question is up
	if scTutorialEndScreen() { return; } //lesson 9: its own end screen's buttons (obTutorial)
	if mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)
	{
		scMatchEndContinue();
	}
}

/// Leave the finished match for the screen that follows it.
function scMatchEndContinue()
{
	var _e = obGameMaster.matchEnd;
	if !_e.music { scMatchEndMusic(_e); } //(can't happen, but never leave the tracks muted)
	sfx(snSelect);
	if _e.next == "gameover"
	{
		room_goto(rmGameOver);
	}
	else if string_pos("tutorial", _e.next) == 1
	{
		//A tutorial lesson won: on to the next one ("tutorial2"...), or the title screen
		audio_stop_sound(snVictory);
		audio_stop_sound(snVictory2);
		obGameMaster.matchEnd = undefined;
		scTutorialStart(real(string_delete(_e.next, 1, 8)));
		return;
	}
	else
	{
		//Campaign objective: on to the next mission's briefing
		audio_stop_sound(snVictory);
		audio_stop_sound(snVictory2);
		scLevelCleanUp();
		obGameMaster.mission = _e.next;
		room_goto(rmMission);
	}
	obGameMaster.matchEnd = undefined;
}

/// The banner's sprite for a result (also drawn on the game over screen by obEndMaster)
function scMatchResultSprite(_winner)
{
	var _br = (obGameMaster.lang == "brazilian");
	if _winner == "P1" && obGameMaster.resultDefender { return _br ? spDefenderVictoryBrazil : spDefenderVictory; } //held out (H6)
	if _winner == "P1" { return _br ? spAttackerVictoryBrazil : spAttackerVictory; }
	if _winner == "P2"
	{
		if obGameMaster.gameType == "MP" { return _br ? spDefenderVictoryBrazil : spDefenderVictory; }
		return GameOver;
	}
	return _br ? spDrawBrazil : spDraw;
}

/// obGameMaster Draw GUI: dim the board, show the result and "click to continue".
function scMatchEndDraw()
{
	if !scMatchEnded() { return; }
	var _e = obGameMaster.matchEnd;
	var _a = clamp((_e.t - _e.delay) / MATCH_END_FADE, 0, 1);
	if _a <= 0 { return; }
	var _gw = display_get_gui_width();
	var _gh = display_get_gui_height();
	draw_set_alpha(0.55 * _a);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _gw, _gh, false);
	draw_set_alpha(1);
	draw_set_color(c_white);
	//The banner settles in from slightly larger
	var _s = 1 + 0.25 * (1 - _a) * (1 - _a);
	draw_sprite_ext(scMatchResultSprite(_e.winner), 0, _gw / 2, _gh / 2 - 40, _s, _s, 0, c_white, _a);
	var _br = (obGameMaster.lang == "brazilian");
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	if _e.next != "gameover" || obGameMaster.resultDefender || _e.reason == "objective" //a campaign objective (H7 for now ends on the game over screen), or a survival level held
	{
		draw_set_alpha(_a);
		scDrawText(_gw / 2, _gh / 2 + 70, _br ? "Missão cumprida!" : "Mission complete!");
	}
	if _e.t >= _e.delay + MATCH_END_FADE + MATCH_END_CLICK && !scTutorialEndScreen()
	{
		draw_set_alpha(0.6 + 0.4 * sin(current_time / 300));
		scDrawText(_gw / 2, _gh / 2 + 150, _br ? "Clique para continuar" : "Click to continue");
	}
	draw_set_alpha(1);
	draw_set_valign(fa_top); //(the game's text defaults: centred, top; see obGameMaster Draw Begin)
}
