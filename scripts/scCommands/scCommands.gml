/// Player commands.
/// Every game action a player takes is written as a small struct, e.g.
///   { type: "move", seat: 0, unit: 12, col: 5, row: 3 }
/// and run through scCommand(), which checks the action is legal, applies it and
/// adds it to the match's command log. Online play will send these same structs
/// to the other machine and run them through scCommand there too, so both games
/// stay identical. That's why units are named by uid (the same on both machines)
/// and tiles by hex column/row, never by instance id.
///
/// Commands: move, attack, heal, energize, baseAttack, townAttack, villageAttack, commander, upgrade,
/// deploy, redeploy, endTurn. Selecting units and opening menus are not
/// commands: they only change what this machine shows.

/// Seat number (0 or 1) for a player object, and back.
function scSeat(_player) { return (_player == obPlayer2) ? 1 : 0; }
function scSeatPlayer(_seat) { return (_seat == 1) ? obPlayer2 : obPlayer1; }

/// Next unit uid. Called from obAbsoluteUnit Create.
function scUnitUidNext()
{
	if !variable_global_exists("nextUnitUid") { global.nextUnitUid = 1; }
	return global.nextUnitUid++;
}

/// Room Start: number the units already on the map, in map order (left to right,
/// then top to bottom) so both machines agree. After loading a save, keep the
/// saved uids and carry on after the highest one.
function scUnitUidRoomStart(_loaded)
{
	global.commandLog = [];
	var _units = [];
	with (obAbsoluteUnit) { array_push(_units, id); }
	if _loaded
	{
		var _max = 0;
		for (var i = 0; i < array_length(_units); i++) { _max = max(_max, _units[i].uid); }
		var _saved = variable_global_exists("nextUnitUid") ? global.nextUnitUid : 1;
		global.nextUnitUid = max(_max + 1, _saved);
		return;
	}
	array_sort(_units, function(_a, _b) { return (_a.x != _b.x) ? (_a.x - _b.x) : (_a.y - _b.y); });
	global.nextUnitUid = 1;
	for (var i = 0; i < array_length(_units); i++) { _units[i].uid = global.nextUnitUid++; }
}

/// The unit with this uid, or noone.
function scUnitByUid(_uid)
{
	var _found = noone;
	with (obAbsoluteUnit) { if uid == _uid { _found = id; } }
	return _found;
}

/// Check, apply and log a command. Returns true if it was applied.
/// _remote: it came from the other player online (see scNet), so don't send it back.
function scCommand(_cmd, _remote = false)
{
	//Online, this machine only issues commands for its own seat
	if scNetOnline() && !_remote && scSeatPlayer(_cmd.seat) != obGameMaster.localPlayer { return false; }
	//The match is decided: no more moves
	if !_remote && scMatchEnded() { return false; }
	if !scCommandValid(_cmd) { return false; }
	if !_remote { _cmd.turn = obGameMaster.turnNumber; }
	if scNetOnline() && !_remote { scNetSend(NET.cmd, json_stringify(_cmd)); }
	var _player = scSeatPlayer(_cmd.seat);
	//The other player's actions out of sight play without sound (online, and the vs AI bot)
	var _theirs = _remote || (obGameMaster.localPlayer != noone && _player != obGameMaster.localPlayer)
		|| (obGameMaster.gameType == "SP" && _player == obPlayer2); //(campaign enemy)
	global.sfxMuted = _theirs && !scCommandSeen(_cmd);
	if !variable_global_exists("commandLog") { global.commandLog = []; }
	array_push(global.commandLog, _cmd);
	scTutorialOnCommand(_cmd); //tutorial lessons: the step may line up rolls (see scTutorial)
	var _unit = variable_struct_exists(_cmd, "unit") ? scUnitByUid(_cmd.unit) : noone;
	var _tile = variable_struct_exists(_cmd, "col") ? scHexTileAt(_cmd.col, _cmd.row) : noone;
	var _statsPre = scStatsPre(_cmd); //match stats (see scStats)
	switch (_cmd.type)
	{
		case "move": scCmdMoveApply(_cmd); break;
		case "redeploy":
			with (_tile) { scRedeploy(_unit); }
			break;
		case "deploy":
			_player.deployingUnit = _cmd.name;
			with (_tile) { scDeploy(_player, _cmd.tier); }
			break;
		case "attack":
			with (scUnitByUid(_cmd.target)) { scAttack(_unit); }
			break;
		case "heal":
			with (scUnitByUid(_cmd.target)) { scHeal(_unit); }
			break;
		case "energize":
			sfx(snEnergize);
			_unit.attacks--;
			_unit.moves--;
			_player.enAv++;
			break;
		case "baseAttack":
			with (scSeatBase(_cmd.base)) { scBaseAttack(_unit); }
			break;
		case "townAttack":
			//H6: the town shares your base's health. Roll the hit as a base attack on
			//the town, then move the damage to your base (which ends the level at 0).
			var _town = scCampaignTown();
			var _was = _town.HV;
			with (_town) { scBaseAttack(_unit); }
			var _dmg = _was - _town.HV;
			_town.HV = _was;
			if _dmg > 0 { _town.hitFlash = 20; }
			var _pool = scSeatBase(0);
			if _pool != noone { _pool.HV -= _dmg; }
			break;
		case "villageAttack":
			//H1: one of your villages, hit like a base (it falls at 0, see obVillageH1)
			var _vil = scCampaignVillageAt(_cmd.col, _cmd.row);
			var _vWas = _vil.HV;
			with (_vil) { scBaseAttack(_unit); }
			if _vil.HV < _vWas { _vil.hitFlash = 20; }
			break;
		case "commander":
			sfx(snCommander, 0);
			_unit.commander = true;
			_player.command = true;
			_player.enAv -= 3;
			break;
		case "upgrade":
			sfx(snUpgrade);
			with (_player) { variable_instance_set(id, _cmd.flag, true); }
			_player.enAv -= scUpgradeCost(_cmd.flag);
			break;
		case "endTurn": scEndTurn(_player); break;
	}
	scStatsPost(_cmd, _statsPre);
	global.sfxMuted = false;
	return true;
}

/// Is this command legal right now?
function scCommandValid(_cmd)
{
	//Only the side whose turn it is can act
	if scSeatPlayer(_cmd.seat) != obGameMaster.activePlayer { return false; }
	//Tutorial: only what the current step asks for
	if !scTutorialAllows(_cmd) { return false; }
	var _player = scSeatPlayer(_cmd.seat);
	var _unit = variable_struct_exists(_cmd, "unit") ? scUnitByUid(_cmd.unit) : noone;
	switch (_cmd.type)
	{
		case "move": return scCmdMoveValid(_cmd);
		case "redeploy": return scCmdRedeployValid(_cmd, _player);
		case "deploy": return scCmdDeployValid(_cmd, _player);
		case "attack": return scCmdAttackValid(_cmd, _player);
		case "heal": return scCmdHealValid(_cmd, _player);
		case "energize":
			if _unit == noone || _unit.pController != _player { return false; }
			return (_player.enAv < _player.enMa && _unit.energize == true && _unit.attacks >= 1 && _unit.moves >= 1 && _unit.tile != "D");
		case "baseAttack":
			var _base = scSeatBase(_cmd.base);
			if _unit == noone || _base == noone || _unit.pController != _player { return false; }
			return (_cmd.base != _cmd.seat && _unit.attacks >= 1);
		case "townAttack": //H6's town, which only the campaign enemy attacks
			var _town = scCampaignTown();
			if _unit == noone || _town == noone || _unit.pController != _player || _cmd.seat != 1 { return false; }
			if _unit.attacks < 1 || _unit.tile == "D" { return false; }
			return scAiReachFrom(_unit, _unit.x, _unit.y, _town, false);
		case "villageAttack": //H1's villages, which only the campaign enemy attacks
			var _v = scCampaignVillageAt(_cmd.col, _cmd.row);
			if _unit == noone || _v == noone || _unit.pController != _player || _cmd.seat != 1 { return false; }
			if _unit.attacks < 1 || _unit.tile == "D" { return false; }
			return scAiReachFrom(_unit, _unit.x, _unit.y, _v, false);
		case "commander":
			if _unit == noone || _unit.pController != _player { return false; }
			return (obGameMaster.commanderOn == true && _player.command == false && _player.enAv >= 3 && obGameMaster.turnNumber >= scCommanderTurn(_player) && _unit.tile != "D");
		case "upgrade":
			var _cost = scUpgradeCost(_cmd.flag);
			return (_cost > 0 && scHasUpgrade(_player, _cmd.flag) == false && _player.enAv >= _cost);
		case "endTurn": return (obGameMaster.turnNumber >= 1);
	}
	return false;
}

/// Can a unit stand on this tile? Impassable tiles (mountains, rocks, water...)
/// are for flyers only. Chaos tiles flip between the two each turn.
function scTileWalkable(_tile, _unit)
{
	if scCampaignBarrier(_tile, _unit) { return false; } //H6: your side of the gates only
	if _unit.flying == true { return true; }
	if !variable_instance_exists(_tile, "passable") { return true; } //plain obTile
	return (_tile.passable == true || _tile.passable == "true");
}

// --- move: one hex, onto an empty tile the unit can stand on

function scCmdMoveValid(_cmd)
{
	var _unit = scUnitByUid(_cmd.unit);
	var _tile = scHexTileAt(_cmd.col, _cmd.row);
	if _unit == noone || _tile == noone { return false; }
	if _unit.pController != scSeatPlayer(_cmd.seat) { return false; }
	if _unit.moves < 1 || _unit.moving == true { return false; }
	if _tile.occupied == true || _tile.occupier != noone { return false; }
	//Deploy zones can't be walked into (moving within your own is a redeploy)
	if scIsDeployTile(_tile, 0) || scIsDeployTile(_tile, 1) { return false; }
	if scHexDistance(_tile, _unit) > 1 { return false; }
	return scTileWalkable(_tile, _unit);
}

function scCmdMoveApply(_cmd)
{
	var _unit = scUnitByUid(_cmd.unit);
	var _tile = scHexTileAt(_cmd.col, _cmd.row);
	_tile.occupier = _unit;
	with (_tile) { scMove(_unit); }
}

/// A tile's Left Pressed during play: move the selected unit here.
function scTileMoveClick()
{
	if !scTileClickOwner() { return; }
	var _unit = obGameMaster.activePlayer.selectedUnit;
	if _unit == noone { return; }
	scCommand({ type: "move", seat: scSeat(obGameMaster.activePlayer), unit: _unit.uid, col: scHexCol(x), row: scHexRow(x, y) });
}

/// A seat's home base (obPlayer1Base / obPlayer2Base), or noone.
function scSeatBase(_seat)
{
	var _obj = (_seat == 1) ? obPlayer2Base : obPlayer1Base;
	return instance_exists(_obj) ? instance_find(_obj, 0) : noone;
}

/// Energy cost of an upgrade flag ("T1AUp" costs 1, "T2BUp" 2...), or 0 if it isn't one.
function scUpgradeCost(_flag)
{
	static _flags = ["T1AUp", "T1BUp", "T1CUp", "T2AUp", "T2BUp", "T3AUp", "T3BUp"];
	if !is_string(_flag) || array_get_index(_flags, _flag) < 0 { return 0; }
	return real(string_char_at(_flag, 2));
}

// --- attack / heal: the attacker's own reach and damage rules live in scAttack / scHeal

/// A unit the attack or heal can be aimed at: alive, not already being hit, not in a deploy zone.
function scCmdTargetOk(_target)
{
	return (_target != noone && _target.state == "idle" && _target.target == false && _target.tile != "D");
}

function scCmdAttackValid(_cmd, _player)
{
	var _unit = scUnitByUid(_cmd.unit);
	var _target = scUnitByUid(_cmd.target);
	if _unit == noone || _unit.pController != _player || !scCmdTargetOk(_target) { return false; }
	return (_target.pController != _player && _unit.attacks >= 1);
}

function scCmdHealValid(_cmd, _player)
{
	var _unit = scUnitByUid(_cmd.unit);
	var _target = scUnitByUid(_cmd.target);
	if _unit == noone || _unit.pController != _player || !scCmdTargetOk(_target) { return false; }
	if _target.pController != _player || _target == _unit { return false; }
	return (_unit.healer == true && _unit.attacks >= 1 && _unit.healCount > 0 && _unit.tile != "D"
		&& scHexDistance(_target, _unit) <= 1 && _target.BHV != _target.MHV);
}

// --- deploy: a picked unit onto one of the side's empty deploy tiles

/// Is this tile one of the seat's deploy tiles?
function scIsDeployTile(_tile, _seat)
{
	return (_tile.object_index == ((_seat == 1) ? obTileP2D : obTileP1D));
}

function scCmdDeployValid(_cmd, _player)
{
	var _tile = scHexTileAt(_cmd.col, _cmd.row);
	if _tile == noone || !scIsDeployTile(_tile, _cmd.seat) || _tile.occupied == true { return false; }
	if _cmd.tier < 1 || _cmd.tier > 3 { return false; }
	var _all = scSelectorUnits();
	var _units = _all[$ _player.faction];
	if is_undefined(_units) || array_get_index(_units[_cmd.tier - 1], _cmd.name) < 0 { return false; }
	var _costs = [1, 3, 5];
	var _counts = [_player.T1Count, _player.T2Count, _player.T3Count];
	var _caps = [_player.T1Cap, _player.T2Cap, _player.T3Cap];
	return (_player.enAv >= _costs[_cmd.tier - 1] && _counts[_cmd.tier - 1] < _caps[_cmd.tier - 1]);
}

function scCmdRedeployValid(_cmd, _player)
{
	var _unit = scUnitByUid(_cmd.unit);
	var _tile = scHexTileAt(_cmd.col, _cmd.row);
	if _unit == noone || _tile == noone || _unit.pController != _player { return false; }
	if !scIsDeployTile(_tile, _cmd.seat) || _tile.occupied == true || _tile.occupier != noone { return false; }
	return (_unit.tile == "D");
}