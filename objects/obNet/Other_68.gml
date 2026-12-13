/// @desc LAN connection events (see scNet)
if transport != "lan" { exit; }
switch (async_load[? "type"])
{
	case network_type_connect:
		//Host: the other game connected
		if state == "hosting" && peerSock < 0
		{
			peerSock = async_load[? "socket"];
			peer = 1;
		}
		break;

	case network_type_non_blocking_connect:
		//Guest: our connection attempt finished
		if state == "joining"
		{
			if async_load[? "succeeded"]
			{
				peerSock = sock;
				peer = 1;
				state = "waiting";
				scNetSend(NET.hello, "");
			}
			else { scNetLost("noconnect"); }
		}
		break;

	case network_type_disconnect:
		if peer != 0 { scNetLost("left"); }
		break;

	case network_type_data:
		var _buf = async_load[? "buffer"];
		buffer_seek(_buf, buffer_seek_start, 0);
		var _kind = buffer_read(_buf, buffer_u8);
		var _text = buffer_read(_buf, buffer_string);
		scNetReceive(peer, _kind, _text);
		break;
}