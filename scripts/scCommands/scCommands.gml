/// Player commands.
/// Every game action a player takes is written as a small struct, e.g.
///   { type: "move", seat: 0, unit: 12, col: 5, row: 3 }
/// and run through scCommand(), which checks the action is legal, applies it and
/// adds it to the match's command log. Online play will send these same structs
/// to the other machine and run them through scCommand there too, so both games
/// stay identical. That's why units are named by uid (the same on both machines)
/// and tiles by hex column/row, never by instance id.
///
/// So far: "move". Attacks, deploys, upgrades and end turn come next.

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
		global.nextUnitUid = _max + 1;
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
function scCommand(_cmd)
{
	if !scCommandValid(_cmd) { return false; }
	if !variable_global_exists("commandLog") { global.commandLog = []; }
	_cmd.turn = obGameMaster.turnNumber;
	array_push(global.commandLog, _cmd);
	switch (_cmd.type)
	{
		case "move": scCmdMoveApply(_cmd); break;
	}
	return true;
}

/// Is this command legal right now?
function scCommandValid(_cmd)
{
	//Only the side whose turn it is can act
	if scSeatPlayer(_cmd.seat) != obGameMaster.activePlayer { return false; }
	switch (_cmd.type)
	{
		case "move": return scCmdMoveValid(_cmd);
	}
	return false;
}

/// Can a unit stand on this tile? Impassable tiles (mountains, rocks, water...)
/// are for flyers only. Chaos tiles flip between the two each turn.
function scTileWalkable(_tile, _unit)
{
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