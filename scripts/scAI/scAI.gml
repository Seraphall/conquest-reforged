/// vs AI: a bot plays one seat (obGameMaster.aiPlayer, Player 2 / the Defender).
/// The bot is just another player: it only acts through scCommand, the same
/// commands a person's clicks send, so every rule check applies to it too. It
/// only reacts to enemy units its own units can see (fog of war, see scFog).
///
/// One action at a time: obGameMaster Step calls scAiStep() every step; the bot
/// waits for moves and attacks to finish playing, picks the next action, and ends
/// its turn when it has nothing left to do. Priorities each time:
///  1. attack a base or a unit in reach (the weakest one)
///  2. heal a hurt neighbour
///  3. move a unit one hex along a path towards the nearest enemy it can see, or
///     the enemy base (ranged units stop two hexes away)
///  4. name a Commander, deploy units (strongest it can afford), buy upgrades
///  5. end the turn
/// An action that was tried and didn't happen isn't tried again that turn, so the
/// bot can't get stuck.

/// True in a vs AI game.
function scAiActive()
{
	var _ai = obGameMaster.aiPlayer;
	return _ai != noone && (_ai == obPlayer1 || _ai == obPlayer2);
}

/// Title screen "vs AI" button: you are the Attacker, the bot the Defender.
function scAiStart()
{
	sfx(snTwinkle);
	obGameMaster.gameType = "MP";
	obGameMaster.localPlayer = obPlayer1;
	obGameMaster.aiPlayer = obPlayer2;
	scJukeboxTrack(snStartMenu);
	scMenuUi("menu", "menu");
	room_goto(rmStartMenu);
}

/// The title screen's vs AI button: left, top, right, bottom.
function scAiButtonRect()
{
	return [640 - 96, 960 - 32, 640 + 96, 960 + 32];
}

/// After you pick the Attacker's faction: the bot picks the Defender's at random
/// and the game goes on to map select. Returns true if that happened.
function scAiPicksDefender()
{
	if !scAiActive() || obGameMaster.aiPlayer != obPlayer2 { return false; }
	scRandomFaction(obPlayer2); //(also sets the map's tile theme)
	with (obJukebox) { scPlayerTheme(obPlayer2); }
	scJukeboxTrack(snMapSelect);
	obGameMaster.activePlayer = obPlayer1;
	scMenuUi("game", "game");
	room_goto(rmAroundTheMountain);
	return true;
}

/// After a save is restored: the save says whether it was a vs AI game.
function scAiAfterLoad()
{
	if scNetConnected() { obGameMaster.aiPlayer = noone; return; } //online: two people
	var _ai = obGameMaster.aiPlayer;
	if _ai == obPlayer1 { obGameMaster.localPlayer = obPlayer2; }
	else if _ai == obPlayer2 { obGameMaster.localPlayer = obPlayer1; }
	else { obGameMaster.aiPlayer = noone; obGameMaster.localPlayer = noone; }
	obGameMaster.aiTurn = -1;
}

/// "AI's turn" banner (obGameMaster Draw GUI).
function scAiDraw()
{
	if !scAiActive() || obGameMaster.turnNumber < 1 || obGameMaster.activePlayer != obGameMaster.aiPlayer { return; }
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	draw_set_color(c_white);
	draw_text_transformed(display_get_gui_width() / 2, 40, (obGameMaster.lang == "brazilian") ? "Vez da IA" : "AI's turn", 0.6, 0.6, 0);
	draw_set_valign(fa_top);
}

/// Called every step by obGameMaster.
function scAiStep()
{
	if !scAiActive() { return; }
	var _gm = obGameMaster;
	var _me = _gm.aiPlayer;
	if _gm.turnNumber < 1 || _gm.activePlayer != _me || _gm.confirmAction != "none" { return; }
	if _gm.alarm[0] > 0 { return; } //the turn is still changing over
	var _seat = scSeat(_me);
	if scSeatBase(0) == noone || scSeatBase(1) == noone { return; } //game over
	if _gm.aiTurn != _gm.turnNumber
	{
		_gm.aiTurn = _gm.turnNumber;
		_gm.aiTried = {};
		_gm.aiWait = 40; //a short pause before the bot starts
		_gm.aiBusy = 0;
	}
	if _gm.aiWait > 0 { _gm.aiWait--; return; }
	//Let moves and attacks finish playing first (give up waiting after 10 seconds)
	var _busy = false;
	with (obAbsoluteUnit) { if moving == true || target == true || state != "idle" { _busy = true; } }
	if _busy && _gm.aiBusy < 600 { _gm.aiBusy++; return; }
	_gm.aiBusy = 0;

	if scAiAct(_me, _seat) { _gm.aiWait = 15; return; }
	scCommand({ type: "endTurn", seat: _seat });
}

/// Run a command unless it was already tried this turn. True if it was applied.
function scAiTry(_cmd)
{
	var _key = json_stringify(_cmd);
	if variable_struct_exists(obGameMaster.aiTried, _key) { return false; }
	var _tried = obGameMaster.aiTried;
	_tried[$ _key] = true;
	return scCommand(_cmd);
}

/// Take one action. True if something was done.
function scAiAct(_me, _seat)
{
	var _foeSeat = 1 - _seat;
	var _foeBase = scSeatBase(_foeSeat);
	var _mine = [];
	var _src = [];
	with (obAbsoluteUnit)
	{
		if pController == _me && dying == false { array_push(_mine, id); array_push(_src, [x, y, scUnitRange(id)]); }
	}
	array_sort(_mine, function(_a, _b) { return _a.uid - _b.uid; });
	//Enemy units we can see (and could hit: not in their deploy zone)
	var _foes = [];
	with (obAbsoluteUnit)
	{
		if pController != _me && dying == false && tile != "D" && scFogSees(_src, x, y) { array_push(_foes, id); }
	}

	//1. Attacks: the enemy base first, then the weakest unit in reach
	for (var i = 0; i < array_length(_mine); i++)
	{
		var _u = _mine[i];
		if _u.attacks < 1 || (_u.tile == "D" && _u.ranged) { continue; }
		if scAiInReach(_u, _foeBase)
		{
			if scAiTry({ type: "baseAttack", seat: _seat, unit: _u.uid, base: _foeSeat }) { return true; }
		}
		var _best = noone;
		for (var j = 0; j < array_length(_foes); j++)
		{
			var _f = _foes[j];
			if !scAiInReach(_u, _f) { continue; }
			if _best == noone || _f.HV < _best.HV { _best = _f; }
		}
		if _best != noone
		{
			if scAiTry({ type: "attack", seat: _seat, unit: _u.uid, target: _best.uid }) { return true; }
		}
	}

	//2. Heals
	for (var i = 0; i < array_length(_mine); i++)
	{
		var _u = _mine[i];
		if _u.healer != true || _u.attacks < 1 { continue; }
		for (var j = 0; j < array_length(_mine); j++)
		{
			var _f = _mine[j];
			if _f == _u || _f.HV >= _f.MHV || scHexDistance(_u, _f) > 1 { continue; }
			if scAiTry({ type: "heal", seat: _seat, unit: _u.uid, target: _f.uid }) { return true; }
		}
	}

	//3. Moves
	var _map = scAiTileMap();
	for (var i = 0; i < array_length(_mine); i++)
	{
		var _u = _mine[i];
		if _u.moves < 1 || _u.moving == true { continue; }
		//A ranged unit that can still shoot something stays put
		if _u.ranged && _u.attacks >= 1 && scAiCanHitAny(_u, _foes, _foeBase) { continue; }
		var _goal = scAiNearest(_u, _foes);
		if _goal == noone { _goal = _foeBase; }
		var _step = scAiStepTowards(_u, _goal, _map);
		if is_array(_step)
		{
			if scAiTry({ type: "move", seat: _seat, unit: _u.uid, col: _step[0], row: _step[1] }) { return true; }
		}
	}

	//4. Spend energy: Commander, then units, then upgrades
	if obGameMaster.commanderOn == true && _me.command == false && _me.enAv >= 3 && obGameMaster.turnNumber >= 25
	{
		var _cmdr = noone;
		for (var i = 0; i < array_length(_mine); i++)
		{
			var _u = _mine[i];
			if _u.tile == "D" { continue; }
			if _cmdr == noone || _u.Tier > _cmdr.Tier { _cmdr = _u; }
		}
		if _cmdr != noone && scAiTry({ type: "commander", seat: _seat, unit: _cmdr.uid }) { return true; }
	}
	if scAiDeploy(_me, _seat, _foeBase) { return true; }
	static _ups = [["T1AUp", 8], ["T1BUp", 8], ["T1CUp", 8], ["T2AUp", 10], ["T2BUp", 10], ["T3AUp", 12], ["T3BUp", 12]];
	for (var i = 0; i < array_length(_ups); i++)
	{
		if _me.turnCount < _ups[i][1] { continue; }
		if scAiTry({ type: "upgrade", seat: _seat, flag: _ups[i][0] }) { return true; }
	}
	return false;
}

/// Can _u attack _target (a unit or base) from where it stands?
function scAiInReach(_u, _target)
{
	if _target == noone { return false; }
	var _d = scHexDistance(_u, _target);
	if _u.ranged { return (_d > 1 && _d <= scUnitRange(_u) && _u.tile != "D"); }
	return (_d <= 1);
}

function scAiCanHitAny(_u, _foes, _base)
{
	if scAiInReach(_u, _base) { return true; }
	for (var j = 0; j < array_length(_foes); j++) { if scAiInReach(_u, _foes[j]) { return true; } }
	return false;
}

/// The closest of _list to _u, or noone.
function scAiNearest(_u, _list)
{
	var _best = noone, _bd = 0;
	for (var j = 0; j < array_length(_list); j++)
	{
		var _d = scHexDistance(_u, _list[j]);
		if _best == noone || _d < _bd { _best = _list[j]; _bd = _d; }
	}
	return _best;
}

/// Every tile on the map by "col,row".
function scAiTileMap()
{
	var _map = {};
	with (obTile) { _map[$ string(scHexCol(x)) + "," + string(scHexRow(x, y))] = id; }
	return _map;
}

/// The tiles next to hex (_c, _r).
function scAiNeighbours(_c, _r, _map)
{
	var _out = [];
	var _x = scHexX(_c), _y = scHexY(_c, _r);
	for (var dc = -1; dc <= 1; dc++)
	{
		for (var dr = -1; dr <= 1; dr++)
		{
			if dc == 0 && dr == 0 { continue; }
			var _t = _map[$ string(_c + dc) + "," + string(_r + dr)];
			if is_undefined(_t) || !instance_exists(_t) { continue; }
			if scHexDistanceXY(_x, _y, _t.x, _t.y) == 1 { array_push(_out, _t); }
		}
	}
	return _out;
}

/// First hex [col, row] of a path that takes _u to where it can hit _goal (melee:
/// next to it, ranged: two hexes away), or as close as it can get. undefined if
/// no move gets it any closer.
function scAiStepTowards(_u, _goal, _map)
{
	if _goal == noone { return undefined; }
	var _want = _u.ranged ? 2 : 1;
	var _gx = _goal.x, _gy = _goal.y;
	var _c0 = scHexCol(_u.x), _r0 = scHexRow(_u.x, _u.y);
	var _bestScore = abs(scHexDistanceXY(_u.x, _u.y, _gx, _gy) - _want);
	if _bestScore == 0 { return undefined; }
	var _bestFirst = undefined;
	var _bestSteps = 0;
	//Breadth-first over empty tiles this unit can stand on
	var _seen = {};
	_seen[$ string(_c0) + "," + string(_r0)] = true;
	var _queue = [[_c0, _r0, undefined, 0]];
	var _head = 0;
	while (_head < array_length(_queue) && _head < 400)
	{
		var _n = _queue[_head]; _head++;
		var _next = scAiNeighbours(_n[0], _n[1], _map);
		for (var k = 0; k < array_length(_next); k++)
		{
			var _t = _next[k];
			var _c = scHexCol(_t.x), _r = scHexRow(_t.x, _t.y);
			var _key = string(_c) + "," + string(_r);
			if variable_struct_exists(_seen, _key) { continue; }
			_seen[$ _key] = true;
			if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
			var _first = is_undefined(_n[2]) ? [_c, _r] : _n[2];
			var _steps = _n[3] + 1;
			var _score = abs(scHexDistanceXY(_t.x, _t.y, _gx, _gy) - _want);
			if _score < _bestScore || (_score == _bestScore && !is_undefined(_bestFirst) && _steps < _bestSteps)
			{
				_bestScore = _score; _bestFirst = _first; _bestSteps = _steps;
			}
			array_push(_queue, [_c, _r, _first, _steps]);
		}
	}
	return _bestFirst;
}

/// Deploy the strongest unit the bot can afford on its free deploy tile closest to
/// the enemy base. True if one was deployed.
function scAiDeploy(_me, _seat, _foeBase)
{
	var _all = scSelectorUnits();
	var _units = _all[$ _me.faction];
	if is_undefined(_units) { return false; }
	var _tileObj = (_seat == 1) ? obTileP2D : obTileP1D;
	var _tile = noone, _td = 0;
	with (_tileObj)
	{
		if occupied == true { continue; }
		var _d = (_foeBase != noone) ? scHexDistance(id, _foeBase) : 0;
		if _tile == noone || _d < _td { _tile = id; _td = _d; }
	}
	if _tile == noone { return false; }
	var _c = scHexCol(_tile.x), _r = scHexRow(_tile.x, _tile.y);
	for (var _tier = 3; _tier >= 1; _tier--)
	{
		var _names = _units[_tier - 1];
		var _name = _names[irandom(array_length(_names) - 1)];
		var _cmd = { type: "deploy", seat: _seat, name: _name, tier: _tier, col: _c, row: _r };
		if scCommandValid(_cmd) && scAiTry(_cmd) { return true; }
	}
	return false;
}