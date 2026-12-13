/// @desc Finish loading a saved game
handoff = false;
handoffReady = false;
if variable_global_exists("pendingLoad") && is_struct(global.pendingLoad)
{
	var _state = global.pendingLoad;
	global.pendingLoad = undefined;
	if asset_get_index(_state.room) == room { scRestoreState(_state); }
}
