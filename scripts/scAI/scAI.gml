/// vs AI: a bot plays one seat (obGameMaster.aiPlayer, Player 2 / the Defender).
/// The bot is just another player: it only acts through scCommand, the same
/// commands a person's clicks send, so every rule check applies to it too, and it
/// only knows about enemy units its own units can see (fog of war, see scFog).
///
/// One action at a time: obGameMaster Step calls scAiStep() every step; the bot
/// waits for moves and attacks to finish playing, then picks its next action and
/// ends its turn when nothing is worth doing. Each pick works from scores:
///  - Attacks: expected damage and the chance to kill (using the real damage
///    rolls, armour and undying), minus the counter-hit a melee defender deals
///    back, weighted by how valuable each unit is. Hitting a hurt unit scores
///    higher, so units naturally gang up to finish things off. Base hits score
///    high, a killing blow on the base highest of all.
///  - Moves: every tile a unit can reach this turn is scored for how close it is
///    to the current objective, how much damage the visible enemy could deal to
///    it next turn (and whether that would kill it), terrain (forest, hills, mud,
///    bog), staying near friends, and an attack it could make after arriving. The
///    unit then steps towards the best tile.
///    A Spirit of the Forest (no base health left, alive only thanks to the forest)
///    only walks through forest, since stepping off kills it; it leaves on purpose
///    only when that pays (Recycle, a needed slot, or an Undying gamble on a big
///    hit), see scAiSacrifice. Healers go to it, since it can't come to them.
///  - Plan: while its army is weaker than what it can see, the bot gathers at a
///    rally point instead of trickling in; when it's strong enough it attacks. If
///    enemies come near its base, everyone defends. Badly hurt units pull back to
///    a healer or the base; healers follow the army.
///  - Energy: Tier 3 whenever it can afford one, otherwise it only spends what
///    would be wasted next turn (or anything when it needs units or is under
///    attack). Picks unit types for their stats and traits and to keep a mix of
///    ranged units and a healer. Energizes idle units, buys an upgrade for the
///    unit it will deploy next (upgrades go to one unit), names a Commander.
///  - Commander timing: the buff (+2 on the Commander, +1 on everyone else) counts for
///    every hit that follows, so Hard always names its Commander before it attacks or
///    moves, and Normal does too whenever a fight is on (enemies near its units or its
///    base), though now and then it forgets until the end of its turn. Easy names it
///    at the end of its turn, after everything else.
/// Difficulty (obGameMaster.aiLevel), see scAiSkill:
///  - Easy plays like someone new to the game: a lot of noise in every score, wary of
///    trading units, spends energy as soon as it has it, never buys upgrades, and
///    forgets about a quarter of its units each turn. (Boldness is strength in this game,
///    so Easy is the most cautious level: a decent player should almost never lose to it.)
///  - Normal plays like an average player: a little noise, gathers before attacking,
///    and pushes on once its army is clearly stronger than what it can see.
///  - Hard plays its best: no noise, bold, spends all its energy, pushes as soon as
///    it's ahead, and names its toughest hitter Commander.
/// Every level keeps its deploy zone and the tiles just outside it clear, so units
/// don't pile up at home with no way out (they used to on BetweenHardPlaces).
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
	scDrawTextTransformed(display_get_gui_width() / 2, 40, (obGameMaster.lang == "brazilian") ? "Vez da IA" : "AI's turn", 0.6, 0.6, 0);
	draw_set_valign(fa_top);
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

/// Difficulty names (1 Easy, 2 Normal, 3 Hard).
function scAiLevelName(_lvl)
{
	var _pt = (obGameMaster.lang == "brazilian");
	switch (_lvl)
	{
		case 1: return _pt ? "Fácil" : "Easy";
		case 3: return _pt ? "Difícil" : "Hard";
	}
	return "Normal";
}

/// The difficulty button on the vs AI faction select (rmStartMenu), between
/// the Guide button (960,335) and "Attacker: Choose your Faction". Only while you pick.
function scAiLevelShown()
{
	return room == rmStartMenu && scAiActive() && obGameMaster.activePlayer == obPlayer1;
}

/// Centre of the difficulty button: halfway between the Guide label and the Attacker line.
#macro AI_LEVEL_X 960
#macro AI_LEVEL_Y 482

/// The difficulty button: left, top, right, bottom (spDifficulty is 256x64, centred).
function scAiLevelRect()
{
	return [AI_LEVEL_X - 128, AI_LEVEL_Y - 32, AI_LEVEL_X + 128, AI_LEVEL_Y + 32];
}

/// Click the difficulty button: the left arrow steps down, anywhere else steps up
/// (both wrap around). Called from obGameMaster Step.
function scAiLevelClick()
{
	if !scAiLevelShown() || !mouse_check_button_pressed(mb_left) { exit; }
	var _r = scAiLevelRect();
	if !point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]) { exit; }
	sfx(snSelect);
	var _gm = obGameMaster;
	if mouse_x < _r[0] + 64 { _gm.aiLevel = ((_gm.aiLevel + 1) mod 3) + 1; }
	else { _gm.aiLevel = (_gm.aiLevel mod 3) + 1; }
}

/// Draw the difficulty button (obGameMaster Draw GUI): frame 0 Easy, 1 Normal, 2 Hard.
function scAiLevelDraw()
{
	if !scAiLevelShown() { exit; }
	var _lvl = clamp(obGameMaster.aiLevel, 1, 3);
	draw_sprite(spDifficulty, _lvl - 1, AI_LEVEL_X, AI_LEVEL_Y);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	draw_set_color(c_white);
	var _ai = (obGameMaster.lang == "brazilian") ? "IA: " : "AI: ";
	scDrawTextTransformed(AI_LEVEL_X, AI_LEVEL_Y - 6, _ai + scAiLevelName(_lvl), 0.7, 0.7, 0);
	draw_set_valign(fa_top);
}

/// Score noise and how much the bot fears losing units, by difficulty.
/// (The campaign's enemies are bolder and a little erratic.)
function scAiNoise() { static _n = [0, 2.5, 0.6, 0]; if obGameMaster.gameType == "SP" { return 0.3; } return _n[clamp(obGameMaster.aiLevel, 1, 3)]; }
function scAiCaution()
{
	if obGameMaster.aiCautionNow >= 0 { return obGameMaster.aiCautionNow; } //set while scoring moves (scAiBestMove)
	static _c = [0, 0.85, 0.4, 0.15];
	if obGameMaster.gameType == "SP" { return 0.4; }
	return _c[clamp(obGameMaster.aiLevel, 1, 3)];
}

/// The rest of a difficulty level's play style (vs AI only; the campaign's enemies use none).
///  zonePen: how much a unit dislikes standing in its own deploy zone (doubled when the zone is full)
///  doorPen: how much it dislikes the tiles just outside the zone while units wait inside
///  push: once its army is this many times stronger than what it can see, it stops gathering
///  pushCaution: and its caution is multiplied by this while it pushes
///  idle: chance each unit sits out a turn (a new player forgetting units)
function scAiSkill(_key)
{
	static _t = {
		zonePen: [0, 1.5, 1.5, 3],
		doorPen: [0, 1, 1, 2],
		push: [0, 0, 1.5, 1.2],
		pushCaution: [1, 1, 0.5, 0.3],
		idle: [0, 0.25, 0, 0],
		commandEarly: [0, 0, 1, 2], //0 end of turn, 1 when a fight is on, 2 always first
		commandForget: [0, 0, 0.2, 0], //chance per turn of naming the Commander late anyway
	};
	if obGameMaster.gameType == "SP" { return (_key == "pushCaution") ? 1 : 0; }
	return _t[$ _key][clamp(obGameMaster.aiLevel, 1, 3)];
}
function scAiJitter() { var _n = scAiNoise(); return (_n > 0) ? random_range(-_n, _n) : 0; }

/// What a unit is worth to its side.
function scAiValue(_u)
{
	var _v = _u.Tier * 3 + _u.AV + _u.MHV * 0.5;
	if _u.healer == true { _v += 2; }
	if _u.ranged == true { _v += 1; }
	if _u.commander == true { _v += 6; }
	return _v;
}

/// A unit's hit: lowest and highest damage (minimum = Tier, +1 upgraded; if that's
/// above AV the two swap, as in scAttack).
function scAiDmgRange(_u)
{
	var _min = _u.Tier + ((_u.upTrig == true) ? 1 : 0);
	return [min(_min, _u.AV), max(_min, _u.AV)];
}

function scAiArmored(_t) { return variable_instance_exists(_t, "armored") && _t.armored == true; }

/// Expected damage of _u's hit on _t (armour: 2 in 3 chance of 1 less, min 1).
function scAiExpDmg(_u, _t)
{
	var _r = scAiDmgRange(_u);
	var _arm = scAiArmored(_t);
	var _sum = 0;
	for (var d = _r[0]; d <= _r[1]; d++) { _sum += (_arm && d > 1) ? d - 2 / 3 : d; }
	return _sum / (_r[1] - _r[0] + 1);
}

/// Chance _u's hit takes _t from _hv to 0.
function scAiKillChance(_u, _t, _hv)
{
	var _r = scAiDmgRange(_u);
	var _arm = scAiArmored(_t);
	var _p = 0;
	for (var d = _r[0]; d <= _r[1]; d++)
	{
		if !_arm { if d >= _hv { _p += 1; } }
		else
		{
			if d >= _hv { _p += 1 / 3; }
			if max(1, d - 1) >= _hv { _p += 2 / 3; }
		}
	}
	_p /= (_r[1] - _r[0] + 1);
	if variable_instance_exists(_t, "undying") && _t.undying == true && _t.deathCount == 0 { _p *= 0.5; }
	return _p;
}

/// Value of a hit that deals _exp with kill chance _kill to _t.
function scAiHitValue(_t, _exp, _kill)
{
	var _val = scAiValue(_t);
	return _kill * _val + (1 - _kill) * min(_exp, _t.HV) / max(1, _t.MHV) * _val * 0.8;
}

/// Could _u, standing at (_fx, _fy), hit _t? (_fromD: that spot is in its deploy zone)
function scAiReachFrom(_u, _fx, _fy, _t, _fromD)
{
	if _t == noone { return false; }
	var _d = scHexDistanceXY(_fx, _fy, _t.x, _t.y);
	if _u.ranged == true { return (_d > 1 && _d <= scUnitRange(_u) && !_fromD); }
	return (_d <= 1);
}

/// Score of _u attacking unit _t: what the hit is worth, minus the counter-hit a
/// melee defender deals back to a melee attacker.
function scAiAttackScore(_u, _t)
{
	var _kill = scAiKillChance(_u, _t, _t.HV);
	var _score = scAiHitValue(_t, scAiExpDmg(_u, _t), _kill);
	if _u.ranged != true && _t.ranged != true
	{
		//A defender killed by the attack doesn't strike back (scAttack), so the risk only counts when it survives
		_score -= (1 - _kill) * scAiCaution() * scAiHitValue(_u, scAiExpDmg(_t, _u), scAiKillChance(_t, _u, _u.HV));
	}
	if _u.slow == true || _u.cripple == true || _u.wound == true { _score += 0.3; }
	return _score;
}

/// Extra worth of hitting a unit that is attacking (or about to attack) our base:
/// every hit it lands there is a step towards losing, so killing it matters most.
function scAiDefendBonus(_ctx, _u, _t)
{
	if _ctx.base == noone { return 0; }
	var _d = scHexDistance(_t, _ctx.base);
	var _reach = (_t.ranged == true) ? 2 : 1;
	if _d <= _reach { return 4 + 6 * scAiKillChance(_u, _t, _t.HV); } //hitting our base now
	if _d <= _reach + 1 { return 2; } //one step away
	return 0;
}

/// Score of _u hitting the enemy base.
function scAiBaseScore(_u, _base)
{
	var _exp = scAiExpDmg(_u, _base);
	return _exp * 2.5 + scAiKillChance(_u, _base, _base.HV) * 100;
}

/// True when computer player _me may take its next action: it's its turn, the
/// turn has finished changing over, the short pause is over and every move and
/// attack has finished playing (it gives up waiting after 10 seconds). On the
/// first call of a new turn it also clears the turn's memory and sets aiFresh.
/// _needBases: stop once either base is gone (game over).
function scAiReady(_me, _needBases)
{
	var _gm = obGameMaster;
	if _gm.turnNumber < 1 || _gm.activePlayer != _me || _gm.confirmAction != "none" { return false; }
	if _gm.alarm[0] > 0 { return false; } //the turn is still changing over
	if _needBases && (scSeatBase(0) == noone || scSeatBase(1) == noone) { return false; }
	if _gm.aiTurn != _gm.turnNumber
	{
		_gm.aiTurn = _gm.turnNumber;
		_gm.aiTried = {};
		_gm.aiWait = 40; //a short pause before it starts
		_gm.aiBusy = 0;
		_gm.aiFresh = true;
		_gm.aiSettle = 0;
		_gm.aiSettleBusy = 0;
	}
	if _gm.aiWait > 0 { _gm.aiWait--; return false; }
	var _busy = false;
	with (obAbsoluteUnit) { if dying == false && (moving == true || target == true || state != "idle") { _busy = true; } }
	if _busy && _gm.aiBusy < 240 { _gm.aiBusy++; _gm.aiGap = 0; return false; }
	if _busy { scAiUnstick(); } //4 seconds and still busy: something is stuck, don't wait on it every action
	_gm.aiBusy = 0;
	//A beat between actions, about as fast as a quick player clicks: the last action has
	//finished playing, now a quarter second before the next one
	if _gm.aiGap < 15 { _gm.aiGap++; return false; }
	return true;
}

/// A unit has looked busy (moving, targeted or not idle) for 4 seconds: report it in
/// the Output window and in ai_stuck.txt in the save folder, then settle it so the bot
/// (and the end-turn button) stop waiting for it.
function scAiUnstick()
{
	var _lines = "";
	with (obAbsoluteUnit)
	{
		if dying == true || (moving == false && target == false && state == "idle") { continue; }
		var _line = "turn " + string(obGameMaster.turnNumber) + " " + name + " uid " + string(uid)
			+ " seat " + string(scSeat(pController)) + " hex " + string(scHexCol(x)) + "," + string(scHexRow(x, y))
			+ " state=" + string(state) + " moving=" + string(moving) + " target=" + string(target)
			+ " visible=" + string(visible) + " alarms=" + string([alarm[2], alarm[3], alarm[5], alarm[6], alarm[7], alarm[9]]);
		show_debug_message("[AI stuck] " + _line);
		_lines += _line + "\n";
		if moving == true && alarm[6] < 0 { x = destX; y = destY; moving = false; speed = 0; }
		if moving == false && alarm[3] < 0 && alarm[5] < 0 && alarm[6] < 0 && alarm[9] < 0 { state = "idle"; }
		if target == true && alarm[2] < 0 && alarm[7] < 0 && alarm[9] < 0 { target = false; battler = false; }
	}
	if _lines == "" { exit; }
	var _f = file_text_open_append("ai_stuck.txt");
	if _f >= 0 { file_text_write_string(_f, _lines); file_text_close(_f); }
}

/// Called every step by obGameMaster.
function scAiStep()
{
	if !scAiActive() || scMatchEnded() { return; }
	var _me = obGameMaster.aiPlayer;
	if !scAiReady(_me, true) { return; }
	obGameMaster.aiFresh = false;
	var _seat = scSeat(_me);
	if scAiAct(_me, _seat) { obGameMaster.aiWait = 15; obGameMaster.aiSettle = 0; obGameMaster.aiSettleBusy = 0; obGameMaster.aiGap = 0; return; }
	if !scAiBoardSettled() { return; } //nothing left to do: let the board settle first
	scCommand({ type: "endTurn", seat: _seat });
}

/// Before the bot (or the campaign enemy) ends its turn: true once the board has been
/// still for half a second: no unit moving, attacking, being hit or dying (until it's
/// gone), and no Treant roots playing. Something still busy after 10 seconds is
/// reported and settled (scAiUnstick) so the turn can't hang.
function scAiBoardSettled()
{
	var _gm = obGameMaster;
	var _busy = instance_exists(obRoots) || instance_exists(obRootsC) || instance_exists(obRootsU) || instance_exists(obRootsCU);
	with (obAbsoluteUnit) { if dying == true || moving == true || target == true || state != "idle" { _busy = true; } }
	if _busy
	{
		_gm.aiSettleBusy++;
		if _gm.aiSettleBusy < 600 { _gm.aiSettle = 0; return false; }
		if _gm.aiSettleBusy == 600 { scAiUnstick(); } //then stop waiting on it
	}
	_gm.aiSettle++;
	return _gm.aiSettle >= 30;
}

/// What the bot knows this action: its units, the enemy units it can see, the
/// bases, the plan and the map.
function scAiContext(_me, _seat)
{
	var _ctx = {
		me: _me, seat: _seat, foeSeat: 1 - _seat,
		base: scSeatBase(_seat), foeBase: scSeatBase(1 - _seat),
		mine: [], field: [], foes: [], targets: [], map: scAiTileMap(),
		mode: "attack", objective: noone, rallyX: 0, rallyY: 0, intruder: noone
	};
	var _src = [];
	with (obAbsoluteUnit)
	{
		if pController == _me && dying == false
		{
			array_push(_ctx.mine, id);
			if tile != "D" { array_push(_ctx.field, id); }
			array_push(_src, [x, y, scUnitRange(id)]);
		}
	}
	array_sort(_ctx.mine, function(_a, _b) { return _a.uid - _b.uid; });
	with (obAbsoluteUnit)
	{
		if pController != _me && dying == false && scFogSees(_src, x, y)
		{
			array_push(_ctx.foes, id); //everything we can see can threaten us...
			if tile != "D" { array_push(_ctx.targets, id); } //...but only these can be hit
		}
	}
	//Plan: defend, gather, or attack
	var _myPow = 0, _foePow = 0;
	for (var i = 0; i < array_length(_ctx.field); i++) { _myPow += scAiValue(_ctx.field[i]); }
	for (var i = 0; i < array_length(_ctx.foes); i++)
	{
		var _f = _ctx.foes[i];
		_foePow += scAiValue(_f);
		if _ctx.base != noone && scHexDistance(_f, _ctx.base) <= 3
		{
			if _ctx.intruder == noone || scHexDistance(_f, _ctx.base) < scHexDistance(_ctx.intruder, _ctx.base) { _ctx.intruder = _f; }
		}
	}
	if _ctx.intruder != noone { _ctx.mode = "defend"; _ctx.objective = _ctx.intruder; }
	else if obGameMaster.aiLevel > 1 && obGameMaster.turnNumber < 40
		&& (array_length(_ctx.field) < 3 || _myPow < _foePow * 1.3)
	{
		_ctx.mode = "gather";
	}
	if _ctx.objective == noone { _ctx.objective = _ctx.foeBase; }
	//Pushing: clearly stronger than everything it can see, so stop gathering and be bolder
	_ctx.caution = scAiCaution();
	var _push = scAiSkill("push");
	if _push > 0
	{
		var _allPow = 0;
		for (var i = 0; i < array_length(_ctx.mine); i++) { _allPow += scAiValue(_ctx.mine[i]); }
		if _ctx.mode == "gather" && _allPow >= _push * max(1, _foePow) && array_length(_ctx.mine) >= 4 { _ctx.mode = "attack"; }
		if _ctx.mode == "attack" && _myPow >= _push * max(1, _foePow) && array_length(_ctx.field) >= 3 { _ctx.caution *= scAiSkill("pushCaution"); }
	}
	//Deploy zone: free tiles, units waiting in it, and the tiles just outside its exits
	_ctx.zoneFree = 0;
	_ctx.zoneUnits = 0;
	_ctx.door = {};
	for (var i = 0; i < array_length(_ctx.mine); i++) { if _ctx.mine[i].tile == "D" { _ctx.zoneUnits++; } }
	var _zoneObj = (_seat == 1) ? obTileP2D : obTileP1D;
	var _zctx = _ctx;
	with (_zoneObj)
	{
		if occupied != true && occupier == noone { _zctx.zoneFree++; }
		var _adj = scAiNeighbours(scHexCol(x), scHexRow(x, y), _zctx.map);
		for (var a = 0; a < array_length(_adj); a++)
		{
			var _t = _adj[a];
			if !scIsDeployTile(_t, 0) && !scIsDeployTile(_t, 1) { _zctx.door[$ string(scHexCol(_t.x)) + "," + string(scHexRow(_t.x, _t.y))] = true; }
		}
	}
	//Easy: a new player forgets about some of their units each turn
	var _idle = scAiSkill("idle");
	if _idle > 0
	{
		var _gm = obGameMaster;
		if _gm.aiIdleTurn != _gm.turnNumber
		{
			_gm.aiIdleTurn = _gm.turnNumber;
			_gm.aiIdle = {};
			var _idleSet = _gm.aiIdle;
			for (var i = 0; i < array_length(_ctx.mine); i++) { if random(1) < _idle { _idleSet[$ string(_ctx.mine[i].uid)] = true; } }
		}
		var _keep = [], _keepField = [];
		for (var i = 0; i < array_length(_ctx.mine); i++)
		{
			var _u = _ctx.mine[i];
			if variable_struct_exists(_gm.aiIdle, string(_u.uid)) { continue; }
			array_push(_keep, _u);
			if _u.tile != "D" { array_push(_keepField, _u); }
		}
		_ctx.mine = _keep;
		_ctx.field = _keepField;
	}
	//Rally point: a third of the way from our base to theirs
	if _ctx.base != noone && _ctx.foeBase != noone
	{
		_ctx.rallyX = lerp(_ctx.base.x, _ctx.foeBase.x, 0.35);
		_ctx.rallyY = lerp(_ctx.base.y, _ctx.foeBase.y, 0.35);
	}
	return _ctx;
}

/// Take one action. True if something was done.
function scAiAct(_me, _seat)
{
	var _ctx = scAiContext(_me, _seat);
	if scAiCommanderEarly(_ctx) && scAiCommander(_ctx) { return true; } //before the buff is wasted
	if scAiBestAttack(_ctx) { return true; }
	if scAiHeal(_ctx) { return true; }
	if scAiRedeploy(_ctx) { return true; }
	if scAiBestMove(_ctx) { return true; }
	if scAiEnergize(_ctx) { return true; }
	if scAiCommander(_ctx) { return true; }
	if scAiDeploy(_ctx) { return true; }
	if scAiUpgrade(_ctx) { return true; }
	return false;
}

/// The best attack any unit can make from where it stands, if it's worth it.
function scAiBestAttack(_ctx, _min = 0.25) //_min: the worst score still worth attacking
{
	var _best = undefined, _bestScore = _min;
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.attacks < 1 { continue; }
		var _inD = (_u.tile == "D");
		if scAiReachFrom(_u, _u.x, _u.y, _ctx.foeBase, _inD)
		{
			var _s = scAiBaseScore(_u, _ctx.foeBase) + scAiJitter();
			if _s > _bestScore { _bestScore = _s; _best = { type: "baseAttack", seat: _ctx.seat, unit: _u.uid, base: _ctx.foeSeat }; }
		}
		for (var j = 0; j < array_length(_ctx.targets); j++)
		{
			var _t = _ctx.targets[j];
			if !scAiReachFrom(_u, _u.x, _u.y, _t, _inD) { continue; }
			var _s = scAiAttackScore(_u, _t) + scAiJitter();
			_s += scAiDefendBonus(_ctx, _u, _t);
			if variable_struct_exists(_ctx, "priority") && _ctx.priority != "" && _t.name == _ctx.priority { _s += 3; } //campaign: e.g. Ryelius first
			if _s > _bestScore { _bestScore = _s; _best = { type: "attack", seat: _ctx.seat, unit: _u.uid, target: _t.uid }; }
		}
	}
	return !is_undefined(_best) && scAiTry(_best);
}

/// Heal the most hurt neighbour a healer can reach.
function scAiHeal(_ctx)
{
	var _best = undefined, _bestNeed = 0;
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.healer != true || _u.attacks < 1 || _u.tile == "D" { continue; }
		for (var j = 0; j < array_length(_ctx.mine); j++)
		{
			var _f = _ctx.mine[j];
			if _f == _u || _f.tile == "D" || _f.HV >= _f.MHV || scHexDistance(_u, _f) > 1 { continue; }
			var _need = (_f.MHV - _f.HV) * scAiValue(_f) / max(1, _f.MHV);
			if scAiSpirit(_f) { _need += scAiValue(_f) * 0.5; } //a heal lets a Spirit of the Forest leave the forest again
			if _need > _bestNeed { _bestNeed = _need; _best = { type: "heal", seat: _ctx.seat, unit: _u.uid, target: _f.uid }; }
		}
	}
	return !is_undefined(_best) && scAiTry(_best);
}

/// Where a unit wants to head: the rally point while gathering, else its objective.
function scAiAimXY(_ctx)
{
	if _ctx.mode == "gather" { return [_ctx.rallyX, _ctx.rallyY]; }
	return [_ctx.objective.x, _ctx.objective.y];
}

/// The free tile just outside the deploy zone that a unit on deploy tile _d could
/// walk onto, closest to (_ax, _ay); noone if there isn't one.
function scAiZoneExit(_ctx, _u, _d, _ax, _ay)
{
	var _best = noone, _bd = 0;
	var _adj = scAiNeighbours(scHexCol(_d.x), scHexRow(_d.x, _d.y), _ctx.map);
	for (var a = 0; a < array_length(_adj); a++)
	{
		var _t = _adj[a];
		if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
		if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
		var _dist = scHexDistanceXY(_t.x, _t.y, _ax, _ay);
		if _best == noone || _dist < _bd { _best = _t; _bd = _dist; }
	}
	return _best;
}

/// Units in the deploy zone can only walk out from its edge, so shuffle them
/// (redeploy is free) onto the edge tile with the best way out. This also keeps
/// the zone from clogging up with units that can never leave.
function scAiRedeploy(_ctx)
{
	var _aim = scAiAimXY(_ctx);
	var _tileObj = (_ctx.seat == 1) ? obTileP2D : obTileP1D;
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.tile != "D" || _u.moving == true { continue; }
		var _c0 = scHexCol(_u.x), _r0 = scHexRow(_u.x, _u.y);
		var _here = _ctx.map[$ string(_c0) + "," + string(_r0)];
		if is_undefined(_here) { continue; }
		var _hereExit = scAiZoneExit(_ctx, _u, _here, _aim[0], _aim[1]);
		var _hereScore = (_hereExit == noone) ? 999 : scHexDistanceXY(_hereExit.x, _hereExit.y, _aim[0], _aim[1]);
		var _best = noone, _bestScore = _hereScore;
		with (_tileObj)
		{
			if id == _here || occupied == true || occupier != noone { continue; }
			var _exit = scAiZoneExit(_ctx, _u, id, _aim[0], _aim[1]);
			if _exit == noone { continue; }
			var _s = scHexDistanceXY(_exit.x, _exit.y, _aim[0], _aim[1]);
			if _s < _bestScore - 0.5 { _best = id; _bestScore = _s; }
		}
		if _best == noone { continue; }
		if scAiTry({ type: "redeploy", seat: _ctx.seat, unit: _u.uid, col: scHexCol(_best.x), row: scHexRow(_best.x, _best.y) }) { return true; }
	}
	return false;
}

/// Damage the visible enemy could deal to _u standing on _tile next turn.
/// Melee units can step once and hit (2 hexes); ranged units shoot from where they
/// are (exactly 2 hexes). Nothing can hit into our deploy zone.
function scAiThreat(_ctx, _u, _tile)
{
	if scIsDeployTile(_tile, _ctx.seat) { return 0; }
	var _dmg = 0;
	for (var i = 0; i < array_length(_ctx.foes); i++)
	{
		var _f = _ctx.foes[i];
		var _d = scHexDistance(_f, _tile);
		var _hits = (_f.ranged == true) ? (_d == 2 && _f.tile != "D") : (_d <= 2);
		if _hits { _dmg += scAiExpDmg(_f, _u); }
	}
	return _dmg;
}

/// How good it is for _u to end up on _tile, _steps moves from where it is.
function scAiTileScore(_ctx, _u, _tile, _steps)
{
	var _score = 0;
	var _hurt = (_u.HV <= max(1, _u.MHV / 3)) && _u.MHV > 1;
	//Objective
	var _ox, _oy, _w = 1;
	if _hurt || (_ctx.mode == "gather" && _u.healer != true)
	{
		if _hurt
		{
			//Pull back: to a healer, or home
			var _heal = noone;
			for (var i = 0; i < array_length(_ctx.mine); i++) { var _m = _ctx.mine[i]; if _m.healer == true && _m != _u && _m.tile != "D" { _heal = _m; } }
			if _heal != noone { _ox = _heal.x; _oy = _heal.y; }
			else if _ctx.base != noone { _ox = _ctx.base.x; _oy = _ctx.base.y; }
			else { _ox = _u.x; _oy = _u.y; } //campaign: no base to fall back to
			_w = 1.2;
		}
		else { _ox = _ctx.rallyX; _oy = _ctx.rallyY; _w = 0.8; }
	}
	else if _u.healer == true && array_length(_ctx.field) > 1
	{
		//Healers stay with the army: aim for a Spirit of the Forest close by (it can't
		//come to us without dying), else the friend furthest forward
		var _front = noone;
		for (var i = 0; i < array_length(_ctx.field); i++)
		{
			var _m = _ctx.field[i];
			if _m != _u && scAiSpirit(_m) && scHexDistance(_m, _u) <= 4 && (_front == noone || scHexDistance(_m, _u) < scHexDistance(_front, _u)) { _front = _m; }
		}
		if _front == noone
		{
			for (var i = 0; i < array_length(_ctx.field); i++)
			{
				var _m = _ctx.field[i];
				if _m == _u { continue; }
				if _front == noone || scHexDistance(_m, _ctx.objective) < scHexDistance(_front, _ctx.objective) { _front = _m; }
			}
		}
		if _front != noone { _ox = _front.x; _oy = _front.y; } else { _ox = _ctx.objective.x; _oy = _ctx.objective.y; }
		_w = 0.8;
	}
	else { _ox = _ctx.objective.x; _oy = _ctx.objective.y; }
	var _dObj = scHexDistanceXY(_tile.x, _tile.y, _ox, _oy);
	if _hurt || _ctx.mode == "gather" { _score -= _w * max(0, _dObj - 1); }
	else { _score -= _w * max(0, _dObj - ((_u.ranged == true) ? 2 : 1)); }
	//In attack mode, also close in on enemies we can see
	if _ctx.mode != "gather" && !_hurt && array_length(_ctx.targets) > 0
	{
		var _near = 99;
		for (var i = 0; i < array_length(_ctx.targets); i++) { _near = min(_near, scHexDistance(_ctx.targets[i], _tile)); }
		_score -= 0.3 * max(0, _near - ((_u.ranged == true) ? 2 : 1));
	}
	//Danger next turn
	var _threat = scAiThreat(_ctx, _u, _tile);
	var _death = (_threat >= _u.HV) ? 1 : _threat / max(1, _u.HV);
	_score -= scAiCaution() * (_hurt ? 2 : 1) * (_death * scAiValue(_u) * 0.6 + _threat * 0.4);
	//Terrain
	var _ter = variable_instance_exists(_tile, "terrain") ? _tile.terrain : "none";
	switch (_ter)
	{
		case "forest": _score += 0.8; break;
		case "forhills": _score += 1.2; break;
		case "hills": _score += 0.6; break;
		case "mud": if _u.flying != true { _score -= 0.6; } break;
		case "bog": if _u.flying != true { _score -= 0.8; } break;
	}
	//Friends close by
	var _friends = 0;
	for (var i = 0; i < array_length(_ctx.field); i++)
	{
		var _m = _ctx.field[i];
		if _m != _u && scHexDistance(_m, _tile) <= 2 { _friends++; }
	}
	_score += 0.4 * min(_friends, 3);
	//Defending: stand guard on the tiles around our base so attackers can't reach it
	if _ctx.mode == "defend" && _ctx.base != noone
	{
		var _dBase = scHexDistance(_tile, _ctx.base);
		if _u.ranged != true && _dBase <= 1 { _score += 1.5; }
		else if _u.ranged == true && _dBase <= 2 { _score += 0.8; }
	}
	//An attack it could still make from there this turn
	var _canHit = _u.attacks >= 1 && ((_u.ranged == true) ? (_steps == 0) : (_u.moved + _steps <= 1));
	if _canHit
	{
		var _fromD = scIsDeployTile(_tile, _ctx.seat);
		var _bestHit = 0;
		if scAiReachFrom(_u, _tile.x, _tile.y, _ctx.foeBase, _fromD) { _bestHit = max(_bestHit, scAiBaseScore(_u, _ctx.foeBase)); }
		for (var i = 0; i < array_length(_ctx.targets); i++)
		{
			var _t = _ctx.targets[i];
			if scAiReachFrom(_u, _tile.x, _tile.y, _t, _fromD) { _bestHit = max(_bestHit, scAiAttackScore(_u, _t) + scAiDefendBonus(_ctx, _u, _t)); }
		}
		_score += _bestHit;
	}
	//Keep the deploy zone and its doorway clear (not while defending the base)
	if _ctx.mode != "defend"
	{
		var _zp = scAiSkill("zonePen");
		if _zp > 0 && scIsDeployTile(_tile, _ctx.seat) { _score -= _zp * ((_ctx.zoneFree <= 1) ? 2 : 1); }
		var _dp = scAiSkill("doorPen");
		if _dp > 0 && _ctx.zoneUnits > 0 && variable_struct_exists(_ctx.door, string(scHexCol(_tile.x)) + "," + string(scHexRow(_tile.x, _tile.y))) { _score -= _dp; }
	}
	return _score;
}

/// Is _t a Forest or Forest Hills tile?
function scAiForestTile(_t)
{
	var _ter = variable_instance_exists(_t, "terrain") ? _t.terrain : "none";
	return _ter == "forest" || _ter == "forhills";
}

/// Spirit of the Forest: a unit with no base health left lives only on the forest's
/// +1 HV, so it dies as soon as it steps onto a tile that isn't Forest or Forest Hills.
function scAiSpirit(_u) { return _u.BHV <= 0 && (_u.tileType == "forest" || _u.tileType == "forhills"); }

/// What a Spirit of the Forest gains by stepping off the forest onto _tile (_steps
/// moves away) rather than staying on _here (_stay: scAiTileScore of _here). It dies
/// there unless Undying brings it back (half the time, once), so it's only worth it
/// for Recycle's energy, for freeing a slot its side needs for a new unit, or, with
/// Undying, for a big enough payoff on that tile (like a killing blow). A unit the
/// enemy would kill where it stands anyway loses less by going.
/// undefined: there's nothing to gain, so never.
function scAiSacrifice(_ctx, _u, _here, _tile, _steps, _stay)
{
	static _costs = [1, 3, 5];
	var _campaignFoe = scCampaignActive() && _ctx.me == obPlayer2; //the campaign enemy has no energy or slots to win back
	var _pay = 0;
	if !_campaignFoe
	{
		if _u.recycle == true { _pay += 1.5; }
		var _t = clamp(_u.Tier, 1, 3);
		var _count = variable_instance_get(_ctx.me, "T" + string(_t) + "Count");
		var _cap = variable_instance_get(_ctx.me, "T" + string(_t) + "Cap");
		if !is_undefined(_count) && !is_undefined(_cap) && _count >= _cap && _ctx.me.enAv >= _costs[_t - 1] { _pay += 1.5; } //it's blocking a new unit
	}
	var _revive = (_u.undying == true && _u.deathCount < 1) ? 0.5 : 0;
	if _pay <= 0 && _revive <= 0 { return undefined; }
	var _doom = (scAiThreat(_ctx, _u, _here) >= _u.HV) ? 0.7 : 0;
	var _gain = (1 - _revive) * (_pay - scAiValue(_u) * (1 - _doom));
	if _revive > 0 { _gain += _revive * (scAiTileScore(_ctx, _u, _tile, _steps) - _stay); }
	return _gain;
}

/// Move the unit that gains the most by moving, one hex towards its best tile.
/// A Spirit of the Forest only walks through forest, and leaves it only when
/// scAiSacrifice says dying there is worth it.
function scAiBestMove(_ctx)
{
	var _bestGain = 0.3, _bestCmd = undefined;
	obGameMaster.aiCautionNow = variable_struct_exists(_ctx, "caution") ? _ctx.caution : -1; //bolder while pushing
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.moves < 1 || _u.moving == true { continue; }
		var _c0 = scHexCol(_u.x), _r0 = scHexRow(_u.x, _u.y);
		var _here = _ctx.map[$ string(_c0) + "," + string(_r0)];
		if is_undefined(_here) { continue; }
		var _stay = scAiTileScore(_ctx, _u, _here, 0);
		var _spirit = scAiSpirit(_u);
		//Every tile it can reach with the moves it has left
		var _depth = min(_u.moves, 3);
		var _seen = {};
		_seen[$ string(_c0) + "," + string(_r0)] = true;
		var _frontier = [[_c0, _r0, undefined]];
		for (var _step = 1; _step <= _depth; _step++)
		{
			var _next = [];
			for (var k = 0; k < array_length(_frontier); k++)
			{
				var _n = _frontier[k];
				var _adj = scAiNeighbours(_n[0], _n[1], _ctx.map);
				for (var a = 0; a < array_length(_adj); a++)
				{
					var _t = _adj[a];
					var _c = scHexCol(_t.x), _r = scHexRow(_t.x, _t.y);
					var _key = string(_c) + "," + string(_r);
					if variable_struct_exists(_seen, _key) { continue; }
					_seen[$ _key] = true;
					if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
					if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; } //no walking into deploy zones
					var _first = is_undefined(_n[2]) ? [_c, _r] : _n[2];
					if _spirit && !scAiForestTile(_t)
					{
						//Off the forest it dies: only on purpose, and it goes no further
						var _sac = scAiSacrifice(_ctx, _u, _here, _t, _step, _stay);
						if !is_undefined(_sac) && _sac + scAiJitter() * 0.5 > _bestGain
						{
							_bestGain = _sac;
							_bestCmd = { type: "move", seat: _ctx.seat, unit: _u.uid, col: _first[0], row: _first[1] };
						}
						continue;
					}
					var _gain = scAiTileScore(_ctx, _u, _t, _step) - _stay + scAiJitter() * 0.5;
					if _gain > _bestGain
					{
						_bestGain = _gain;
						_bestCmd = { type: "move", seat: _ctx.seat, unit: _u.uid, col: _first[0], row: _first[1] };
					}
					array_push(_next, [_c, _r, _first]);
				}
			}
			_frontier = _next;
		}
	}
	obGameMaster.aiCautionNow = -1;
	return !is_undefined(_bestCmd) && scAiTry(_bestCmd);
}

/// Energize units with nothing better to do (no enemy close, energy to gain).
function scAiEnergize(_ctx)
{
	var _me = _ctx.me;
	if _me.enAv >= _me.enMa { return false; }
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.energize != true || _u.attacks < 1 || _u.moves < 1 || _u.tile == "D" { continue; }
		var _close = false;
		for (var j = 0; j < array_length(_ctx.foes); j++) { if scHexDistance(_ctx.foes[j], _u) <= 3 { _close = true; } }
		if _close { continue; }
		if scAiTry({ type: "energize", seat: _ctx.seat, unit: _u.uid }) { return true; }
	}
	return false;
}

/// True if the Commander should be named now, before attacking and moving, so every
/// hit this turn gets the buff. Hard: always. Normal: when a fight is on (a visible enemy
/// within 3 hexes of one of its field units, or near its base), unless it forgets this
/// turn. Easy and the campaign: no, it's named at the end of the turn.
function scAiCommanderEarly(_ctx)
{
	var _early = scAiSkill("commandEarly");
	if _early <= 0 { return false; }
	if _early >= 2 { return true; }
	var _gm = obGameMaster;
	if _gm.aiComTurn != _gm.turnNumber
	{
		_gm.aiComTurn = _gm.turnNumber;
		_gm.aiComForget = (random(1) < scAiSkill("commandForget"));
	}
	if _gm.aiComForget { return false; }
	if _ctx.intruder != noone { return true; }
	for (var i = 0; i < array_length(_ctx.field); i++)
	{
		for (var j = 0; j < array_length(_ctx.foes); j++) { if scHexDistance(_ctx.foes[j], _ctx.field[i]) <= 3 { return true; } }
	}
	return false;
}

/// Name the most valuable unit in the field Commander.
function scAiCommander(_ctx)
{
	var _me = _ctx.me;
	if obGameMaster.commanderOn != true || _me.command == true || _me.enAv < 3 || obGameMaster.turnNumber < scCommanderTurn(_me) { return false; }
	var _best = noone, _bestV = -1;
	var _hard = (obGameMaster.gameType != "SP" && obGameMaster.aiLevel == 3);
	for (var i = 0; i < array_length(_ctx.field); i++)
	{
		var _u = _ctx.field[i];
		var _v = scAiValue(_u);
		if _hard
		{
			//Hard: the unit that gains most from the aura: average hit x health (x2 for double strike)
			var _r = scAiDmgRange(_u);
			_v = (_r[0] + _r[1]) / 2 * _u.HV * ((_u.doubleStrike == true) ? 2 : 1) * ((_u.healer == true) ? 1.3 : 1);
		}
		if _best == noone || _v > _bestV { _best = _u; _bestV = _v; }
	}
	return _best != noone && scAiTry({ type: "commander", seat: _ctx.seat, unit: _best.uid });
}

/// How much a unit type (scUnitStats entry) fits the army right now.
function scAiTypeScore(_e, _ranged, _healers, _army)
{
	var _s = _e.AV + _e.HV * 0.6;
	static _traits = ["armored", "doubleStrike", "flying", "frenzy", "undying", "vampirism", "slow", "cripple", "wound", "energyDrain", "energize", "recycle"];
	static _worth = [1.5, 1.5, 0.6, 0.5, 0.8, 0.5, 0.5, 0.5, 0.5, 0.6, 0.3, 0.3];
	for (var i = 0; i < array_length(_traits); i++)
	{
		if variable_struct_exists(_e, _traits[i]) && _e[$ _traits[i]] == true { _s += _worth[i]; }
	}
	if _e.maxMoves > 1 { _s += 0.6; }
	if _e.ranged == true { _s += (_ranged < max(1, _army * 0.35)) ? 2 : -1; }
	if _e.healer == true { _s += (_healers == 0 && _army >= 3) ? 2.5 : -1.5; }
	return _s + scAiJitter();
}

/// Deploy a unit if it's a good time: Tier 3 whenever it can, otherwise only
/// energy that would go to waste next turn, unless it's short of units or under
/// attack (or on Easy).
function scAiDeploy(_ctx)
{
	var _me = _ctx.me;
	var _seat = _ctx.seat;
	var _all = scSelectorUnits();
	var _units = _all[$ _me.faction];
	if is_undefined(_units) { return false; }
	//Where: the free deploy tile nearest the trouble (or the enemy base)
	var _aim = (_ctx.intruder != noone) ? _ctx.intruder : _ctx.foeBase;
	var _tileObj = (_seat == 1) ? obTileP2D : obTileP1D;
	//(edge tiles with a free way out first, so new units aren't boxed in)
	var _tile = noone, _td = 0;
	var _ctxRef = _ctx;
	with (_tileObj)
	{
		if occupied == true || occupier != noone { continue; }
		var _d = (_aim != noone) ? scHexDistance(id, _aim) : 0;
		var _out = false;
		var _adj = scAiNeighbours(scHexCol(x), scHexRow(x, y), _ctxRef.map);
		for (var a = 0; a < array_length(_adj); a++)
		{
			var _t = _adj[a];
			if !scIsDeployTile(_t, 0) && !scIsDeployTile(_t, 1) && _t.occupied != true && _t.occupier == noone { _out = true; }
		}
		if !_out { _d += 50; }
		if _tile == noone || _d < _td { _tile = id; _td = _d; }
	}
	if _tile == noone { return false; }
	//How much to spend
	var _cap = (_me.enTo < _me.enMa) ? _me.enTo + 1 : _me.enTo;
	var _waste = max(0, _me.enAv + obGameMaster.pCharge - _cap);
	var _urgent = (_ctx.intruder != noone) || array_length(_ctx.mine) < 3 || obGameMaster.aiLevel == 1
		|| (obGameMaster.gameType != "SP" && obGameMaster.aiLevel == 3); //Hard spends all its energy
	var _counts = [_me.T1Count, _me.T2Count, _me.T3Count];
	var _caps = [_me.T1Cap, _me.T2Cap, _me.T3Cap];
	var _costs = [1, 3, 5];
	var _canT3 = _counts[2] < _caps[2] && _me.enMa >= 5;
	var _tier = 0;
	for (var t = 3; t >= 1; t--)
	{
		var _cost = _costs[t - 1];
		if _me.enAv < _cost || _counts[t - 1] >= _caps[t - 1] { continue; }
		if t == 3 || _urgent || _waste >= _cost || !_canT3 { _tier = t; break; }
	}
	if _tier == 0 { return false; }
	//Which unit of that tier: one whose upgrade is waiting, otherwise its favourite
	var _pick = scAiUpgradedPick(_me, _units, _tier);
	if is_undefined(_pick) { _pick = scAiPreferred(_ctx, _units, _tier); }
	var _c = scHexCol(_tile.x), _r = scHexRow(_tile.x, _tile.y);
	var _cmd = { type: "deploy", seat: _seat, name: _pick, tier: _tier, col: _c, row: _r };
	return scCommandValid(_cmd) && scAiTry(_cmd);
}

/// The unit of a tier the bot would deploy now (scAiTypeScore, with its difficulty noise).
function scAiPreferred(_ctx, _units, _tier)
{
	var _ranged = 0, _healers = 0;
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		if _ctx.mine[i].ranged == true { _ranged++; }
		if _ctx.mine[i].healer == true { _healers++; }
	}
	var _stats = scUnitStats();
	var _names = _units[_tier - 1];
	var _pick = undefined, _pickScore = -999;
	for (var i = 0; i < array_length(_names); i++)
	{
		var _e = _stats[$ _names[i]];
		var _s = is_struct(_e) ? scAiTypeScore(_e, _ranged, _healers, array_length(_ctx.mine)) : random(1);
		if _s > _pickScore { _pickScore = _s; _pick = _names[i]; }
	}
	return _pick;
}

/// The bot's upgrade flags, by tier and selector slot (slot s upgrades _units[tier][s]).
function scAiUpgradeFlags()
{
	static _flags = [["T1AUp", "T1BUp", "T1CUp"], ["T2AUp", "T2BUp"], ["T3AUp", "T3BUp"]];
	return _flags;
}

/// A unit of this tier whose upgrade the bot has bought and not used yet, or undefined.
function scAiUpgradedPick(_me, _units, _tier)
{
	var _flags = scAiUpgradeFlags();
	var _names = _units[_tier - 1];
	for (var s = 0; s < array_length(_flags[_tier - 1]) && s < array_length(_names); s++)
	{
		if scHasUpgrade(_me, _flags[_tier - 1][s]) { return _names[s]; }
	}
	return undefined;
}

/// Upgrade the unit it will deploy next. An upgrade only goes to the next unit of that
/// type deployed (see the unit Step events), so it buys one for the unit it would pick
/// in a tier it still has room in, and deploys that unit next (scAiDeploy). Cheapest
/// tier first, one waiting upgrade per tier, and only with energy that would otherwise
/// go to waste next turn, so upgrades never cost it a unit or a saved-up Tier 3.
function scAiUpgrade(_ctx)
{
	var _me = _ctx.me;
	var _all = scSelectorUnits();
	var _units = _all[$ _me.faction];
	if is_undefined(_units) { return false; }
	if obGameMaster.upgradesOn != true { return false; } //upgrades switched off in the game settings
	if obGameMaster.gameType != "SP" && obGameMaster.aiLevel == 1 { return false; } //Easy: a new player doesn't buy upgrades
	var _flags = scAiUpgradeFlags();
	static _turns = [8, 10, 12];
	var _keep = (_me.T3Count < _me.T3Cap && _me.enMa >= 5 && _ctx.intruder == noone) ? 5 : 0;
	var _counts = [_me.T1Count, _me.T2Count, _me.T3Count];
	var _caps = [_me.T1Cap, _me.T2Cap, _me.T3Cap];
	var _cap = (_me.enTo < _me.enMa) ? _me.enTo + 1 : _me.enTo;
	var _waste = max(0, _me.enAv + obGameMaster.pCharge - _cap); //energy over next turn's cap
	for (var t = 0; t < 3; t++)
	{
		if _me.turnCount < _turns[t] || _counts[t] >= _caps[t] { continue; }
		if !is_undefined(scAiUpgradedPick(_me, _units, t + 1)) { continue; } //one already waiting
		var _pick = scAiPreferred(_ctx, _units, t + 1);
		var _s = array_get_index(_units[t], _pick);
		if _s < 0 || _s >= array_length(_flags[t]) { continue; }
		var _flag = _flags[t][_s];
		var _cost = scUpgradeCost(_flag);
		if _me.enAv < _cost || _waste < _cost { continue; }
		if _keep > 0 && _me.enAv - _cost < _keep { continue; } //saving for a Tier 3
		if scAiTry({ type: "upgrade", seat: _ctx.seat, flag: _flag }) { return true; }
	}
	return false;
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