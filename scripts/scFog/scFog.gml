/// Fog of war.
/// The screen shows one player's view: the "viewer". Only what the viewer's own
/// units can see is drawn; everything else stays under the shadow tiles.
///  - Campaign: always the human player's side (units with npc == false).
///  - Local multiplayer: the player whose turn it is, behind the "pass the
///    controls" screen (obGameMaster.handoff) so the other player can't watch.
///  - Online / vs AI (later): obGameMaster.localPlayer, fixed for the match.
/// Visibility is worked out once per step here, instead of by every unit and
/// every shadow tile looping over all units in their own Step events.

/// The player whose view is on screen, or noone while the handoff screen is up.
function scFogViewer()
{
	if obGameMaster.gameType != "MP" { return obPlayer1; }
	if obGameMaster.localPlayer != noone { return obGameMaster.localPlayer; }
	if obGameMaster.handoff { return noone; }
	return obGameMaster.activePlayer;
}

/// True if any vision source in _src ([x, y, range] entries) can see hex (_x, _y).
function scFogSees(_src, _x, _y)
{
	for (var i = 0; i < array_length(_src); i++)
	{
		var _s = _src[i];
		if scHexDistanceXY(_s[0], _s[1], _x, _y) <= _s[2] { return true; }
	}
	return false;
}

/// Recompute what the viewer can see and show/hide units, buildings and shadows.
/// Called once per step from obGameMaster.
function scFogUpdate()
{
	if !instance_exists(obAbsoluteUnit) && !instance_exists(obTileShadow) && !instance_exists(obNPCBuilding) { return; }
	var _viewer = scFogViewer();
	var _campaign = (obGameMaster.gameType != "MP");
	var _src = [];
	with (obAbsoluteUnit)
	{
		fogMine = _campaign ? (npc == false) : (pController == _viewer);
		if fogMine { array_push(_src, [x, y, scUnitRange(id)]); }
	}
	//Your own buildings (H1's villages, H6's town) show their own hex, as deploy tiles do (range 0:
	//nothing around them)
	with (obVillageH1) { array_push(_src, [x, y, 0]); }
	with (obTownH6) { array_push(_src, [x, y, 0]); }
	global.fogSources = _src;
	with (obAbsoluteUnit) { visible = fogMine || scFogSees(_src, x, y); }
	with (obNPCBuilding) { visible = scFogSees(_src, x, y); }
	with (obTileShadow) { visible = !scFogSees(_src, x, y); }
	//A tutorial lesson without fog: everything in view
	if obGameMaster.fogOff
	{
		with (obAbsoluteUnit) { visible = true; }
		with (obNPCBuilding) { visible = true; }
		with (obTileShadow) { visible = false; }
	}
}

/// True while board clicks should be ignored (the handoff screen is up, or online
/// it's the other player's turn).
/// Board objects check this at the top of their Left Pressed events.
function scInputLocked()
{
	if obGameMaster.handoff { return true; }
	//The match is decided: the board is only for show now
	if scMatchEnded() { return true; }
	//Online: the board is yours only on your turn
	if scNetOnline() && obGameMaster.activePlayer != obGameMaster.localPlayer { return true; }
	//vs AI: hands off while the bot plays
	if scAiActive() && obGameMaster.activePlayer == obGameMaster.aiPlayer { return true; }
	//Campaign: hands off during the enemy turn
	if obGameMaster.gameType == "SP" && obGameMaster.activePlayer == obPlayer2 { return true; }
	//Tutorial: the click is on the coach panel, not the board under it
	if scTutorialPanelHit() { return true; }
	return false;
}

/// Draw the "pass the controls" screen over everything (obGameMaster Draw GUI).
function scHandoffDraw()
{
	if !obGameMaster.handoff { return; }
	var _w = display_get_gui_width(), _h = display_get_gui_height();
	draw_set_alpha(1);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _w, _h, false);
	var _p1 = (obGameMaster.activePlayer == obPlayer1);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	draw_set_color(_p1 ? #E86A17 : #1EA7E1);
	switch (obGameMaster.lang)
	{
		case "brazilian":
			scDrawText(_w / 2, _h / 2 - 40, _p1 ? "Vez do Atacante" : "Vez do Defensor");
			draw_set_color(c_white);
			scDrawTextTransformed(_w / 2, _h / 2 + 40, "Passe o controle e clique quando estiver pronto", 0.6, 0.6, 0);
			break;
		default:
			scDrawText(_w / 2, _h / 2 - 40, _p1 ? "Attacker's turn" : "Defender's turn");
			draw_set_color(c_white);
			scDrawTextTransformed(_w / 2, _h / 2 + 40, "Pass the controls, then click when ready", 0.6, 0.6, 0);
			break;
	}
	draw_set_valign(fa_top);
	draw_set_color(c_white);
}