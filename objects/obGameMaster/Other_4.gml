/// @desc Finish loading a saved game, number the units
var _loaded = false;
scStatsRoomStart(); //Match stats: close a match that has ended or been left
handoff = false;
matchEnd = undefined; //a new room: any match ending is over
handoffReady = false;
if variable_global_exists("pendingLoad") && is_struct(global.pendingLoad)
{
	var _state = global.pendingLoad;
	global.pendingLoad = undefined;
	if asset_get_index(_state.room) == room { scRestoreState(_state); _loaded = true; }
}
if !_loaded { scUnitSnapRoomStart(); } //units placed in the room editor sit on their tile's centre
scUnitUidRoomStart(_loaded);
scCampaignRoomStart(_loaded);
scTutorialRoomStart(); //a tutorial lesson: fog switch and the coach

//Online host: a save was loaded during setup; send it to the guest and play it
if _loaded && variable_global_exists("netHostLoad") && global.netHostLoad
{
	global.netHostLoad = false;
	if instance_exists(obNet) && obNet.state == "setup"
	{
		obNet.pickAsked = false;
		scNetSendSnapshot();
		obNet.state = "match";
		scMatchStart(); //does nothing once the match is past turn 0
	}
}

//Online guest: the host's match has arrived, start it here too (see scNet)
if _loaded && variable_global_exists("netPendingStart") && global.netPendingStart
{
	global.netPendingStart = false;
	obNet.state = "match";
	scMatchStart();
}
