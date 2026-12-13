/// @desc Finish loading a saved game, number the units
var _loaded = false;
handoff = false;
handoffReady = false;
if variable_global_exists("pendingLoad") && is_struct(global.pendingLoad)
{
	var _state = global.pendingLoad;
	global.pendingLoad = undefined;
	if asset_get_index(_state.room) == room { scRestoreState(_state); _loaded = true; }
}
scUnitUidRoomStart(_loaded);
