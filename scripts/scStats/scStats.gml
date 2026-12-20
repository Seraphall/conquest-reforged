/// Match stats: records what happens in a match while it's played, for playtesting
/// and balance work. Nothing here changes the game.
///
/// What is recorded (global.matchStats, one struct per match):
///  - the match: mode (local / vsAI / online / lan / campaign), map, factions, settings,
///    winner, how it ended, turn counts, base health
///  - per seat: deploys by tier, energy spent (deploy / upgrade / commander), energy gained
///    by Energize, energy drained, actions taken, upgrades and commander with the turn
///  - per unit (by uid): name, tier, deploy turn, death turn and killer, kills, damage dealt
///    and taken (attacks and strike backs apart), base damage, healing, upgraded, commander
///  - one snapshot per turn: energy, cap, units alive by tier, base health
///  - "sim": the same match in the balance simulator's result format (map, f1, f2, winner,
///    turn, tc, base, ustats, spent), so its analysis scripts can read playtests directly
///
/// Hooks: scCommand (every player action, every mode, online both machines), obAbsoluteUnit
/// Alarm_2 (damage landing) and Step (death), scHeal, scAttack/scRetaliate (energy drain),
/// scBaseStep / turn limit / obGameMaster Room Start (match end), scRestoreState (saves).
///
/// Each finished match is written to the game's save folder as stats/<id>.json as soon as
/// it ends. Ctrl+Shift+S (hidden) writes stats_export.json, stats_matches.csv and
/// stats_units.csv next to it, with every saved match plus the one being played, and copies
/// the folder path to the clipboard. On Windows the folder is %LOCALAPPDATA%\<game name>\.

#macro STATS_VERSION 1
#macro STATS_DIR "stats"

// --- helpers

function __scStatsPad(_n) { return (_n < 10) ? "0" + string(_n) : string(_n); }

/// "2026-12-13 16:05:09"
function __scStatsTime(_dt)
{
	return string(date_get_year(_dt)) + "-" + __scStatsPad(date_get_month(_dt)) + "-" + __scStatsPad(date_get_day(_dt))
		+ " " + __scStatsPad(date_get_hour(_dt)) + ":" + __scStatsPad(date_get_minute(_dt)) + ":" + __scStatsPad(date_get_second(_dt));
}

/// Seat (0 Attacker / 1 Defender) of a player object, -1 for anything else
function __scStatsSeatOf(_player)
{
	if _player == obPlayer1 { return 0; }
	if _player == obPlayer2 { return 1; }
	return -1;
}

function __scStatsSeatNew(_player)
{
	return {
		faction: _player.faction,
		turns: 0,
		deploys: [0, 0, 0], //by tier
		spent: { deploy: 0, upgrade: 0, commander: 0 },
		energized: 0, //energy gained by Energize
		drained: 0, //energy this side lost to Energy Drain
		drainDealt: 0, //energy this side drained from the other
		kills: 0,
		deaths: 0,
		dmgDealt: 0,
		dmgTaken: 0,
		baseDmgDealt: 0,
		healed: 0,
		actions: {}, //command type -> count
		upgrades: [], //{ flag, turn, seatTurn }
		commander: undefined, //{ unit, uid, turn, seatTurn }
		baseHV: 0,
		unspentTotal: 0 //energy left over at the end of each own turn, summed
	};
}

/// Is a match being recorded right now?
function scStatsActive()
{
	return variable_global_exists("matchStats") && is_struct(global.matchStats) && global.matchStats.status == "in_progress";
}

function __scStatsMode()
{
	if obGameMaster.gameType == "SP" { return scTutorialRoom() ? "tutorial" : "campaign"; }
	if scNetOnline() { return (obNet.transport == "lan") ? "lan" : "online"; }
	if scAiActive() { return "vsAI"; }
	return "local";
}

// --- start / end

/// The first turn has begun (obGameMaster Alarm_0, turnNumber 1). _loaded: picked up from
/// a save that had no stats in it.
function scStatsBegin(_loaded = false)
{
	if scStatsActive() { scStatsEnd("none", "abandoned"); }
	var _gm = obGameMaster;
	var _mode = __scStatsMode();
	var _now = date_current_datetime();
	var _map = room_get_name(room);
	//Online, both machines name the match the same (they share the game random state),
	//so the two copies can be told apart from two different matches
	var _id;
	if _mode == "online" || _mode == "lan" { _id = "net-" + string(global.gameRandomState) + "-" + _map; }
	else
	{
		_id = string(date_get_year(_now)) + __scStatsPad(date_get_month(_now)) + __scStatsPad(date_get_day(_now))
			+ "-" + __scStatsPad(date_get_hour(_now)) + __scStatsPad(date_get_minute(_now)) + __scStatsPad(date_get_second(_now))
			+ "-" + string(irandom_range(1000, 9999));
	}
	global.matchStats = {
		version: STATS_VERSION,
		matchId: _id,
		status: "in_progress", //"finished" / "abandoned"
		started: __scStatsTime(_now),
		ended: "",
		build: __scStatsTime(GM_build_date),
		loadedFromSave: _loaded,
		startTurn: _gm.turnNumber,
		mode: _mode,
		localSeat: __scStatsSeatOf(_gm.localPlayer), //-1 in Local hot-seat
		aiSeat: __scStatsSeatOf(_gm.aiPlayer),
		aiLevel: scAiActive() ? _gm.aiLevel : 0,
		mission: _gm.mission,
		map: _map,
		factions: [obPlayer1.faction, obPlayer2.faction],
		settings: {
			baseHealth: _gm.pHealth, maxEnergy: _gm.pEnergy, charge: _gm.pCharge,
			limitTurns: _gm.limitTurns, turnLimit: _gm.turnLimit,
			suddenDeath: _gm.suddenDeath, suddenTurn: _gm.suddenTurn,
			commanderOn: _gm.commanderOn, upgradesOn: _gm.upgradesOn,
			caps: [_gm.t1Limit, _gm.t2Limit, _gm.t3Limit]
		},
		winner: "", //"P1" / "P2" / "none"
		winnerSeat: -1,
		winnerFaction: "",
		endReason: "", //"base", "turnLimit", "objective", "campaignLoss", "abandoned"
		turns: 0, //obGameMaster.turnNumber at the end (both sides' turns together)
		seats: [__scStatsSeatNew(obPlayer1), __scStatsSeatNew(obPlayer2)],
		units: {}, //uid -> unit record
		timeline: [], //one snapshot at the end of every turn
		sim: undefined
	};
	var _b0 = scSeatBase(0), _b1 = scSeatBase(1);
	if _b0 != noone { global.matchStats.seats[0].baseHV = _b0.HV; }
	if _b1 != noone { global.matchStats.seats[1].baseHV = _b1.HV; }
	//Units already on the map (campaign, or a save without stats)
	with (obAbsoluteUnit) { scStatsUnit(id, true); }
}

/// The match is over. _winner: "P1", "P2" or "none". Saves it to stats/<id>.json.
function scStatsEnd(_winner, _reason)
{
	if !scStatsActive() { return; }
	var _m = global.matchStats;
	__scStatsRefresh(_m);
	_m.status = (_reason == "abandoned") ? "abandoned" : "finished";
	_m.ended = __scStatsTime(date_current_datetime());
	_m.winner = _winner;
	_m.winnerSeat = (_winner == "P1") ? 0 : ((_winner == "P2") ? 1 : -1);
	_m.winnerFaction = (_m.winnerSeat >= 0) ? _m.factions[_m.winnerSeat] : "";
	_m.endReason = _reason;
	_m.sim = scStatsSimRow(_m);
	if _m.turns >= 1 { __scStatsSave(_m); }
}

/// Leaving a match before it ends (restart, quit, back to the title screen)
function scStatsAbandon()
{
	if scStatsActive() { scStatsEnd("none", "abandoned"); }
}

/// obGameMaster Room Start: a match that ended in a way the hooks didn't see
/// (campaign objectives, Ryelius) is closed here.
function scStatsRoomStart()
{
	if !scStatsActive() { return; }
	if room == rmGameOver
	{
		var _w = instance_exists(obEndMaster) ? obEndMaster.winner : "none";
		var _reason = "other";
		if global.matchStats.mode == "campaign" { _reason = (_w == "P1") ? "objective" : "campaignLoss"; }
		scStatsEnd(_w, _reason);
	}
	else if room == rmMission && global.matchStats.mode == "campaign" { scStatsEnd("P1", "objective"); } //next mission's briefing
	else if room == rmTitleScreen || room == rmStartMenu || room == rmStartMenuCampaign { scStatsAbandon(); }
}

/// Bring the totals that are read off the game (turns, base health, upgraded, alive) up to date
function __scStatsRefresh(_m)
{
	if !instance_exists(obGameMaster) { return; }
	_m.turns = obGameMaster.turnNumber;
	if instance_exists(obPlayer1) { _m.seats[0].turns = obPlayer1.turnCount; }
	if instance_exists(obPlayer2) { _m.seats[1].turns = obPlayer2.turnCount; }
	for (var s = 0; s < 2; s++)
	{
		var _b = scSeatBase(s);
		if _b != noone { _m.seats[s].baseHV = max(0, _b.HV); }
	}
	with (obAbsoluteUnit)
	{
		var _r = _m.units[$ string(uid)];
		if !is_undefined(_r) && upTrig == true { _r.upgraded = true; }
	}
}

// --- units

/// The stats record of a unit, made on first use. _placed: it was on the map, not deployed.
function scStatsUnit(_u, _placed = false)
{
	if !scStatsActive() || !instance_exists(_u) { return undefined; }
	var _key = string(_u.uid);
	var _r = global.matchStats.units[$ _key];
	if is_undefined(_r)
	{
		var _seat = __scStatsSeatOf(_u.pController);
		_r = {
			uid: _u.uid,
			name: _u.name,
			tier: _u.Tier,
			seat: _seat,
			faction: (_seat >= 0) ? _u.pController.faction : "",
			placed: _placed,
			deployTurn: obGameMaster.turnNumber,
			deploySeatTurn: (_seat >= 0) ? _u.pController.turnCount : 0,
			upgraded: (_u.upTrig == true),
			commander: false,
			commanderTurn: -1,
			diedTurn: -1,
			killedBy: "", //unit name, "" while alive, "other" if no unit dealt the last hit this turn
			killedByUid: -1,
			kills: 0,
			attacks: 0,
			dmgDealt: 0, //by its own attacks
			strikeBackDealt: 0, //by striking back
			dmgTaken: 0,
			baseDmg: 0,
			heals: 0,
			healDone: 0,
			healReceived: 0,
			moves: 0,
			energized: 0,
			lastHitBy: -1,
			lastHitTurn: -1
		};
		global.matchStats.units[$ _key] = _r;
	}
	return _r;
}

/// Damage landed (obAbsoluteUnit Alarm_2, on _dst). _strikeBack: it was a strike back.
function scStatsHit(_src, _dst, _dmg, _strikeBack)
{
	if !scStatsActive() { return; }
	var _d = scStatsUnit(_dst);
	if is_undefined(_d) { return; }
	_d.dmgTaken += _dmg;
	if _d.seat >= 0 { global.matchStats.seats[_d.seat].dmgTaken += _dmg; }
	if !instance_exists(_src) { return; }
	var _s = scStatsUnit(_src);
	if is_undefined(_s) { return; }
	if _strikeBack { _s.strikeBackDealt += _dmg; }
	else { _s.dmgDealt += _dmg; }
	if _s.seat >= 0 { global.matchStats.seats[_s.seat].dmgDealt += _dmg; }
	_d.lastHitBy = _s.uid;
	_d.lastHitTurn = obGameMaster.turnNumber;
}

/// A unit has started dying (obAbsoluteUnit Step). Credits the kill to the last unit that
/// hit it this turn.
function scStatsDeath(_u)
{
	if !scStatsActive() { return; }
	var _r = scStatsUnit(_u);
	if is_undefined(_r) || _r.diedTurn >= 0 { return; }
	_r.diedTurn = obGameMaster.turnNumber;
	_r.upgraded = _r.upgraded || (_u.upTrig == true);
	if _r.seat >= 0 { global.matchStats.seats[_r.seat].deaths += 1; }
	_r.killedBy = "other";
	if _r.lastHitTurn == obGameMaster.turnNumber && _r.lastHitBy >= 0
	{
		var _k = global.matchStats.units[$ string(_r.lastHitBy)];
		if !is_undefined(_k)
		{
			_k.kills += 1;
			_r.killedBy = _k.name;
			_r.killedByUid = _k.uid;
			if _k.seat >= 0 { global.matchStats.seats[_k.seat].kills += 1; }
		}
	}
}

/// obAbsoluteUnit Step, after the death checks
function scStatsDeathCheck()
{
	if dying == true && statsDead == false
	{
		statsDead = true;
		scStatsDeath(id);
	}
}

/// A heal (scHeal, on the patient)
function scStatsHeal(_healer, _patient, _amount)
{
	if !scStatsActive() { return; }
	var _h = scStatsUnit(_healer);
	var _p = scStatsUnit(_patient);
	if !is_undefined(_h)
	{
		_h.heals += 1;
		_h.healDone += _amount;
		if _h.seat >= 0 { global.matchStats.seats[_h.seat].healed += _amount; }
	}
	if !is_undefined(_p) { _p.healReceived += _amount; }
}

/// Energy Drain: _victim (a player) lost 1 energy to the other side
function scStatsDrain(_victim)
{
	if !scStatsActive() { return; }
	var _s = __scStatsSeatOf(_victim);
	if _s < 0 { return; }
	global.matchStats.seats[_s].drained += 1;
	global.matchStats.seats[1 - _s].drainDealt += 1;
}

// --- commands (scCommand)

/// Before a command is applied: what the stats need from the game as it is now
function scStatsPre(_cmd)
{
	if !scStatsActive() { return undefined; }
	switch (_cmd.type)
	{
		case "baseAttack":
			var _b = scSeatBase(_cmd.base);
			return (_b != noone) ? _b.HV : undefined;
		case "townAttack": //H6: the town's hits come off Player 1's base
			var _pb = scSeatBase(0);
			return (_pb != noone) ? _pb.HV : undefined;
		case "villageAttack": //H1: one of your villages
			var _pv = scCampaignVillageAt(_cmd.col, _cmd.row);
			return (_pv != noone) ? _pv.HV : undefined;
		case "deploy": return variable_global_exists("nextUnitUid") ? global.nextUnitUid : undefined; //the uid the new unit will get
		case "endTurn": __scStatsSnapshot(scSeatPlayer(_cmd.seat)); return undefined;
	}
	return undefined;
}

/// After a command was applied
function scStatsPost(_cmd, _pre)
{
	if !scStatsActive() { return; }
	var _m = global.matchStats;
	var _seat = _cmd.seat;
	var _side = _m.seats[_seat];
	var _player = scSeatPlayer(_seat);
	_side.actions[$ _cmd.type] = (is_undefined(_side.actions[$ _cmd.type]) ? 0 : _side.actions[$ _cmd.type]) + 1;
	var _unit = variable_struct_exists(_cmd, "unit") ? scUnitByUid(_cmd.unit) : noone;
	var _r = (_unit != noone) ? scStatsUnit(_unit) : undefined;
	switch (_cmd.type)
	{
		case "move": if !is_undefined(_r) { _r.moves += 1; } break;
		case "attack": if !is_undefined(_r) { _r.attacks += 1; } break;
		case "deploy":
			var _costs = [1, 3, 5];
			_side.deploys[_cmd.tier - 1] += 1;
			_side.spent.deploy += _costs[_cmd.tier - 1];
			if !is_undefined(_pre)
			{
				var _new = scUnitByUid(_pre);
				if _new != noone { scStatsUnit(_new); }
			}
			break;
		case "energize":
			_side.energized += 1;
			if !is_undefined(_r) { _r.energized += 1; }
			break;
		case "baseAttack":
			var _b = scSeatBase(_cmd.base);
			if !is_undefined(_pre) && _b != noone
			{
				var _dmg = max(0, _pre - _b.HV);
				_side.baseDmgDealt += _dmg;
				_m.seats[_cmd.base].baseHV = max(0, _b.HV);
				if !is_undefined(_r) { _r.baseDmg += _dmg; _r.attacks += 1; }
			}
			break;
		case "townAttack":
			var _pb = scSeatBase(0);
			if !is_undefined(_pre) && _pb != noone
			{
				var _dmg = max(0, _pre - _pb.HV);
				_side.baseDmgDealt += _dmg;
				_side.townDmg = (is_undefined(_side[$ "townDmg"]) ? 0 : _side.townDmg) + _dmg;
				_m.seats[0].baseHV = max(0, _pb.HV);
				if !is_undefined(_r) { _r.baseDmg += _dmg; _r.attacks += 1; }
			}
			break;
		case "villageAttack":
			if !is_undefined(_pre)
			{
				var _pv = scCampaignVillageAt(_cmd.col, _cmd.row);
				var _dmg = max(0, _pre - ((_pv != noone) ? _pv.HV : 0));
				_side.baseDmgDealt += _dmg;
				_side.townDmg = (is_undefined(_side[$ "townDmg"]) ? 0 : _side.townDmg) + _dmg;
				if !is_undefined(_r) { _r.baseDmg += _dmg; _r.attacks += 1; }
			}
			break;
		case "commander":
			_side.spent.commander += 3;
			if !is_undefined(_r)
			{
				_r.commander = true;
				_r.commanderTurn = obGameMaster.turnNumber;
				_side.commander = { unit: _r.name, uid: _r.uid, turn: obGameMaster.turnNumber, seatTurn: _player.turnCount };
			}
			break;
		case "upgrade":
			_side.spent.upgrade += scUpgradeCost(_cmd.flag);
			array_push(_side.upgrades, { flag: _cmd.flag, turn: obGameMaster.turnNumber, seatTurn: _player.turnCount });
			break;
	}
}

/// End of _player's turn: one line of the timeline
function __scStatsSnapshot(_player)
{
	var _m = global.matchStats;
	var _seat = __scStatsSeatOf(_player);
	var _alive = [[0, 0, 0], [0, 0, 0]];
	var _hp = [0, 0];
	with (obAbsoluteUnit)
	{
		var _s = __scStatsSeatOf(pController);
		if _s >= 0 && dying == false && Tier >= 1 && Tier <= 3
		{
			_alive[_s][Tier - 1] += 1;
			_hp[_s] += max(0, HV);
		}
	}
	var _bases = [0, 0];
	for (var s = 0; s < 2; s++)
	{
		var _b = scSeatBase(s);
		if _b != noone { _bases[s] = max(0, _b.HV); _m.seats[s].baseHV = _bases[s]; }
	}
	_m.seats[_seat].unspentTotal += _player.enAv;
	array_push(_m.timeline, {
		turn: obGameMaster.turnNumber,
		seat: _seat,
		seatTurn: _player.turnCount,
		energyLeft: _player.enAv,
		energyCap: _player.enTo,
		alive: _alive,
		fieldHV: _hp,
		baseHV: _bases
	});
}

// --- the balance simulator's format (balance-sim/run_matches.py)

/// One match as the simulator writes it: winner 0 / 1 / undefined (null), ustats by unit name
function scStatsSimRow(_m)
{
	var _ustats = {};
	var _costs = [0, 1, 3, 5];
	var _keys = variable_struct_get_names(_m.units);
	for (var i = 0; i < array_length(_keys); i++)
	{
		var _r = _m.units[$ _keys[i]];
		if _r.seat < 0 { continue; } //(campaign map units with no side)
		var _u = _ustats[$ _r.name];
		if is_undefined(_u)
		{
			_u = { deployed: 0, energy: 0, dmg: 0, taken: 0, kills: 0, deaths: 0, base: 0, heal: 0 };
			_ustats[$ _r.name] = _u;
		}
		if !_r.placed { _u.deployed += 1; _u.energy += _costs[clamp(_r.tier, 0, 3)]; }
		_u.dmg += _r.dmgDealt + _r.strikeBackDealt;
		_u.taken += _r.dmgTaken;
		_u.kills += _r.kills;
		_u.deaths += (_r.diedTurn >= 0) ? 1 : 0;
		_u.base += _r.baseDmg;
		_u.heal += _r.healDone;
	}
	return {
		map: _m.map,
		f1: _m.factions[0],
		f2: _m.factions[1],
		k1: (_m.aiSeat == 0) ? "game_ai" + string(_m.aiLevel) : "human",
		k2: (_m.aiSeat == 1) ? "game_ai" + string(_m.aiLevel) : "human",
		seed: _m.matchId,
		winner: (_m.winnerSeat >= 0) ? _m.winnerSeat : undefined,
		turn: _m.turns,
		tc: [_m.seats[0].turns, _m.seats[1].turns],
		base: [_m.seats[0].baseHV, _m.seats[1].baseHV],
		ustats: _ustats,
		spent: [_m.seats[0].spent, _m.seats[1].spent]
	};
}

// --- saves (scCaptureState / scRestoreState)

/// The stats to put in a save
function scStatsForSave()
{
	if !scStatsActive() { return undefined; }
	__scStatsRefresh(global.matchStats);
	return global.matchStats;
}

/// A save was loaded (end of scRestoreState)
function scStatsAfterLoad(_state)
{
	if !instance_exists(obGameMaster) || obGameMaster.turnNumber < 1 { return; }
	var _saved = variable_struct_exists(_state, "stats") ? _state.stats : undefined;
	if is_struct(_saved) && variable_struct_exists(_saved, "matchId")
	{
		if scStatsActive() && global.matchStats.matchId != _saved.matchId { scStatsAbandon(); }
		global.matchStats = _saved;
		global.matchStats.status = "in_progress";
	}
	else if !scStatsActive() { scStatsBegin(true); }
}

// --- files

function __scStatsWriteText(_file, _text)
{
	var _f = file_text_open_write(_file);
	if _f == -1 { return false; }
	file_text_write_string(_f, _text);
	file_text_close(_f);
	return true;
}

function __scStatsSave(_m)
{
	if !directory_exists(STATS_DIR) { directory_create(STATS_DIR); }
	var _name = string_replace_all(string_replace_all(_m.matchId, ":", ""), " ", "_");
	__scStatsWriteText(STATS_DIR + "/" + _name + ".json", json_stringify(_m));
}

/// Every match saved in stats/
function __scStatsLoadAll()
{
	var _list = [];
	if !directory_exists(STATS_DIR) { return _list; }
	var _files = [];
	var _f = file_find_first(STATS_DIR + "/*.json", fa_none);
	while (_f != "")
	{
		array_push(_files, _f);
		_f = file_find_next();
	}
	file_find_close();
	array_sort(_files, true);
	for (var i = 0; i < array_length(_files); i++)
	{
		var _h = file_text_open_read(STATS_DIR + "/" + _files[i]);
		if _h == -1 { continue; }
		var _json = "";
		while (!file_text_eof(_h)) { _json += file_text_read_string(_h); file_text_readln(_h); }
		file_text_close(_h);
		try
		{
			var _m = json_parse(_json);
			if is_struct(_m) { array_push(_list, _m); }
		}
		catch (_e) { }
	}
	return _list;
}

function __scStatsCsv(_v)
{
	if is_undefined(_v) { return ""; }
	if is_bool(_v) { return _v ? "1" : "0"; }
	var _s = string(_v);
	if string_pos(",", _s) > 0 || string_pos("\"", _s) > 0 { _s = "\"" + string_replace_all(_s, "\"", "\"\"") + "\""; }
	return _s;
}

function __scStatsCsvRow(_values)
{
	var _out = "";
	for (var i = 0; i < array_length(_values); i++) { _out += ((i > 0) ? "," : "") + __scStatsCsv(_values[i]); }
	return _out + "\n";
}

/// Ctrl+Shift+S: write every match (saved ones and the current one) to
/// stats_export.json, stats_matches.csv and stats_units.csv. Returns how many matches.
function scStatsExport()
{
	var _all = __scStatsLoadAll();
	if scStatsActive()
	{
		var _cur = global.matchStats;
		__scStatsRefresh(_cur);
		_cur.sim = scStatsSimRow(_cur);
		array_push(_all, _cur);
	}
	var _export = {
		version: STATS_VERSION,
		exported: __scStatsTime(date_current_datetime()),
		build: __scStatsTime(GM_build_date),
		count: array_length(_all),
		matches: _all
	};
	__scStatsWriteText("stats_export.json", json_stringify(_export, true));

	var _mc = __scStatsCsvRow(["match_id", "status", "started", "mode", "ai_seat", "ai_level", "map", "p1_faction", "p2_faction",
		"winner_seat", "winner_faction", "end_reason", "turns", "p1_turns", "p2_turns", "p1_base_hv", "p2_base_hv",
		"p1_deploys_t1", "p1_deploys_t2", "p1_deploys_t3", "p2_deploys_t1", "p2_deploys_t2", "p2_deploys_t3",
		"p1_kills", "p2_kills", "p1_dmg_dealt", "p2_dmg_dealt", "p1_base_dmg", "p2_base_dmg",
		"p1_spent_deploy", "p1_spent_upgrade", "p1_spent_commander", "p2_spent_deploy", "p2_spent_upgrade", "p2_spent_commander",
		"p1_energized", "p2_energized", "p1_unspent_total", "p2_unspent_total", "p1_upgrades", "p2_upgrades",
		"p1_commander_turn", "p2_commander_turn", "loaded_from_save"]);
	var _uc = __scStatsCsvRow(["match_id", "map", "seat", "faction", "unit", "tier", "uid", "placed", "deploy_turn",
		"died_turn", "killed_by", "kills", "attacks", "dmg_dealt", "strike_back_dealt", "dmg_taken", "base_dmg",
		"heal_done", "moves", "energized", "upgraded", "commander", "commander_turn"]);
	for (var i = 0; i < array_length(_all); i++)
	{
		var _m = _all[i];
		var _a = _m.seats[0], _b = _m.seats[1];
		_mc += __scStatsCsvRow([_m.matchId, _m.status, _m.started, _m.mode, _m.aiSeat, _m.aiLevel, _m.map, _m.factions[0], _m.factions[1],
			_m.winnerSeat, _m.winnerFaction, _m.endReason, _m.turns, _a.turns, _b.turns, _a.baseHV, _b.baseHV,
			_a.deploys[0], _a.deploys[1], _a.deploys[2], _b.deploys[0], _b.deploys[1], _b.deploys[2],
			_a.kills, _b.kills, _a.dmgDealt, _b.dmgDealt, _a.baseDmgDealt, _b.baseDmgDealt,
			_a.spent.deploy, _a.spent.upgrade, _a.spent.commander, _b.spent.deploy, _b.spent.upgrade, _b.spent.commander,
			_a.energized, _b.energized, _a.unspentTotal, _b.unspentTotal, array_length(_a.upgrades), array_length(_b.upgrades),
			is_struct(_a.commander) ? _a.commander.turn : -1, is_struct(_b.commander) ? _b.commander.turn : -1, _m.loadedFromSave]);
		var _keys = variable_struct_get_names(_m.units);
		array_sort(_keys, function(_x, _y) { return real(_x) - real(_y); });
		for (var k = 0; k < array_length(_keys); k++)
		{
			var _r = _m.units[$ _keys[k]];
			_uc += __scStatsCsvRow([_m.matchId, _m.map, _r.seat, _r.faction, _r.name, _r.tier, _r.uid, _r.placed, _r.deployTurn,
				_r.diedTurn, _r.killedBy, _r.kills, _r.attacks, _r.dmgDealt, _r.strikeBackDealt, _r.dmgTaken, _r.baseDmg,
				_r.healDone, _r.moves, _r.energized, _r.upgraded, _r.commander, _r.commanderTurn]);
		}
	}
	__scStatsWriteText("stats_matches.csv", _mc);
	__scStatsWriteText("stats_units.csv", _uc);
	clipboard_set_text(game_save_id);
	return array_length(_all);
}

// --- the hidden key and its message (obGameMaster Step / Draw GUI)

function scStatsKeys()
{
	if obGameMaster.confirmAction != "none" { return; }
	if keyboard_check(vk_control) && keyboard_check(vk_shift) && keyboard_check_pressed(ord("S"))
	{
		var _n = scStatsExport();
		obGameMaster.statsToast = "Match stats exported (" + string(_n) + " matches). Folder copied to clipboard:\n" + game_save_id;
		obGameMaster.statsToastTime = 300;
	}
}

function scStatsDraw()
{
	if obGameMaster.statsToastTime <= 0 { return; }
	obGameMaster.statsToastTime--;
	draw_set_font(fnGuide);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	var _w = display_get_gui_width();
	var _h = string_height(obGameMaster.statsToast) + 20;
	draw_set_alpha(0.8);
	draw_set_color(c_black);
	draw_rectangle(_w / 2 - 700, 20, _w / 2 + 700, 20 + _h, false);
	draw_set_alpha(1);
	draw_set_color(c_white);
	scDrawText(_w / 2, 30, obGameMaster.statsToast);
}
