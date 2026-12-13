/// @desc Steam lobby events
if transport == "lan" && state != "off" { exit; }
switch (async_load[? "event_type"])
{
	case "lobby_created":
		if async_load[? "success"] { steam_lobby_join_id(steam_lobby_get_lobby_id()); }
		else { state = "nosteam"; }
		break;

	case "lobby_joined":
		if !async_load[? "success"] { state = "nosteam"; break; }
		if steam_lobby_is_owner()
		{
			state = "hosting";
			steam_lobby_activate_invite_overlay();
		}
		else
		{
			state = "waiting";
			peer = steam_lobby_get_owner_id();
			scNetSend(NET.hello, "");
		}
		break;

	case "lobby_join_requested":
		//A friend's invite was accepted from the Steam overlay
		if state == "off" && room == rmTitleScreen
		{
			transport = "steam";
			state = "joining";
			steam_lobby_join_id(async_load[? "lobby_id"]);
		}
		break;

	case "lobby_chat_update":
		//2 left, 4 disconnected, 8 kicked, 16 banned
		if peer != 0 && async_load[? "user_id"] == peer && (async_load[? "change_flags"] & (2 | 4 | 8 | 16)) { scNetLost("left"); }
		break;
}