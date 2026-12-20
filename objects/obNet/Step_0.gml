/// @desc Packets, the command inbox, and the status screens
if steam_initialised() && transport == "steam"
{
	while (steam_net_packet_receive())
	{
		var _sender = steam_net_packet_get_sender_id();
		buffer_seek(inbuf, buffer_seek_start, 0);
		steam_net_packet_get_data(inbuf);
		buffer_seek(inbuf, buffer_seek_start, 0);
		var _kind = buffer_read(inbuf, buffer_u8);
		var _text = buffer_read(inbuf, buffer_string);
		scNetReceive(_sender, _kind, _text);
	}
}
if state == "match" { scNetProcessInbox(); }

//Host: the Attacker is picked, hand the Defender's pick to the guest
if scNetHostWaitingPick() && !pickAsked { pickAsked = true; scNetSend(NET.pick, ""); }

switch (state)
{
	case "off":
		//Title screen Online button
		if room == rmTitleScreen && mouse_check_button_pressed(mb_left) && !scMenuLocked()
		{
			var _r = scNetButtonRect();
			if point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]) { sfx(snSelect); scNetHost(); }
			_r = scNetButtonRect(true);
			if point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]) { sfx(snSelect); state = "lanmenu"; }
		}
		break;
	case "lanmenu":
		if keyboard_check_pressed(ord("H")) { scNetLanHost(); }
		else if keyboard_check_pressed(ord("J")) { scNetLanJoinAsk(); }
		else if keyboard_check_pressed(vk_escape) { state = "off"; }
		break;
	case "creating": case "hosting": case "joining": case "waiting":
		if keyboard_check_pressed(vk_escape) { scNetLeave(); }
		break;
	case "lost": case "nosteam":
		if mouse_check_button_pressed(mb_left)
		{
			if state == "nosteam" { state = "off"; }
			else { scRestartGame(); }
		}
		break;
}