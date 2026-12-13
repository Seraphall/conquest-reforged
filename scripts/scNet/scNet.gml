/// Online play over Steam (lockstep).
/// Both machines run the same game. The host sets the match up, sends the whole
/// starting state once (the same snapshot the save system makes), and from then
/// on each side only sends its commands (see scCommands). Each machine applies
/// every command in the same order, so the games stay identical.
///
/// Flow:
///  Host: title screen "Online" -> lobby is created and the Steam invite overlay
///  opens -> a friend accepts -> the host picks the Attacker's faction -> the
///  guest picks the Defender's -> the host picks the map and rules as in VS and
///  presses Start -> the guest receives the match and both play.
///  Seats: the host is the Attacker (Player 1), the guest the Defender (Player 2).
///  obNet (created by obGameMaster) owns the lobby and the packets.

enum NET
{
	hello = 1,	//guest -> host: I'm in the lobby
	welcome = 2,	//host -> guest: you're Player 2, wait for the match
	snap = 3,	//host -> guest: one piece of the starting state
	start = 4,	//host -> guest: that was the last piece, start
	cmd = 5,	//either way: a command
	bye = 6,	//either way: I'm leaving
	pick = 7,	//host -> guest: choose the Defender's faction now
	faction = 8	//guest -> host: the faction the guest chose
}

#macro NET_CHUNK 50000

/// True during an online match (commands are being exchanged).
function scNetOnline()
{
	return instance_exists(obNet) && obNet.state == "match";
}

/// True if this machine is connected to another player (setting up or playing).
function scNetConnected()
{
	return instance_exists(obNet) && obNet.peer != 0 && (obNet.state == "setup" || obNet.state == "waiting" || obNet.state == "match");
}

/// Send one packet (kind + text) to the other player.
function scNetSend(_kind, _text)
{
	if !instance_exists(obNet) || obNet.peer == 0 { return false; }
	var _buf = buffer_create(string_byte_length(_text) + 2, buffer_fixed, 1);
	buffer_write(_buf, buffer_u8, _kind);
	buffer_write(_buf, buffer_string, _text);
	var _ok = steam_net_packet_send(obNet.peer, _buf, buffer_tell(_buf));
	buffer_delete(_buf);
	return _ok;
}

/// Host: send the starting state, in pieces, then "start".
function scNetSendSnapshot()
{
	var _json = json_stringify(scCaptureState());
	var _len = string_length(_json);
	var _n = max(1, ceil(_len / NET_CHUNK));
	for (var i = 0; i < _n; i++)
	{
		scNetSend(NET.snap, string_copy(_json, i * NET_CHUNK + 1, NET_CHUNK));
	}
	scNetSend(NET.start, string(_n));
}

/// Title screen: start hosting.
function scNetHost()
{
	if !steam_initialised() { obNet.state = "nosteam"; return; }
	obNet.state = "creating";
	steam_lobby_create(steam_lobby_type_friends_only, 2);
}

/// Leave the lobby and forget the other player.
function scNetLeave()
{
	if !instance_exists(obNet) { return; }
	if obNet.peer != 0 { scNetSend(NET.bye, ""); }
	steam_lobby_leave();
	obNet.peer = 0;
	obNet.state = "off";
	obNet.inbox = [];
	obGameMaster.localPlayer = noone;
}

/// The connection ended mid-setup or mid-match: show why, then back to the title.
function scNetLost(_why)
{
	if obNet.state == "lost" { return; }
	steam_lobby_leave();
	obNet.peer = 0;
	obNet.state = "lost";
	obNet.lostWhy = _why;
}

/// Host, once a guest has joined: go through the usual VS setup screens.
function scNetBeginSetup()
{
	obNet.state = "setup";
	obGameMaster.gameType = "MP";
	obGameMaster.localPlayer = obPlayer1;
	sfx(snTwinkle);
	audio_stop_sound(obJukebox.currentTrack);
	obJukebox.currentTrack = snStartMenu;
	obAudioMaster.placement = "menu";
	room_goto(rmStartMenu);
}

/// Handle one received packet.
function scNetReceive(_sender, _kind, _text)
{
	with (obNet)
	{
		switch (_kind)
		{
			case NET.hello:
				if state == "hosting"
				{
					peer = _sender;
					scNetSend(NET.welcome, "");
					scNetBeginSetup();
				}
				break;
			case NET.welcome:
				if _sender == peer
				{
					state = "waiting";
					obGameMaster.gameType = "MP";
					obGameMaster.localPlayer = obPlayer2;
				}
				break;
			case NET.snap:
				if _sender == peer { array_push(snapParts, _text); }
				break;
			case NET.start:
				if _sender == peer
				{
					var _joined = "";
					for (var i = 0; i < array_length(snapParts); i++) { _joined += snapParts[i]; }
					snapParts = [];
					var _state = undefined;
					try { _state = json_parse(_joined); } catch (_e) { _state = undefined; }
					if !is_struct(_state) || real(_text) < 1 { scNetLost("desync"); break; }
					global.netPendingStart = true;
					scBeginLoad(_state);
				}
				break;
			case NET.cmd:
				if _sender == peer
				{
					var _cmd = undefined;
					try { _cmd = json_parse(_text); } catch (_e) { _cmd = undefined; }
					if is_struct(_cmd) { array_push(inbox, _cmd); }
				}
				break;
			case NET.pick:
				//Guest: choose the Defender's faction on the usual screens
				if _sender == peer && state == "waiting"
				{
					state = "picking";
					obGameMaster.activePlayer = obPlayer2;
					obInfo.toggle = true;
					obInfo.roomType = "menu";
					obAudioMaster.placement = "menu";
					room_goto(rmStartMenu);
				}
				break;
			case NET.faction:
				//Host: the guest chose; carry on to map select as VS does
				if _sender == peer && state == "setup" && obGameMaster.activePlayer == obPlayer2
				{
					obPlayer2.faction = _text;
					var _tt = scFactionTileTheme(_text);
					if !is_undefined(_tt) { obGameMaster.tileTheme = _tt; }
					with (obJukebox) { scPlayerTheme(obPlayer2); }
					obInfo.toggle = true;
					obInfo.roomType = "game";
					audio_stop_sound(obJukebox.currentTrack);
					obJukebox.currentTrack = snMapSelect;
					obGameMaster.activePlayer = obPlayer1;
					obAudioMaster.placement = "game";
					pickAsked = false;
					room_goto(rmAroundTheMountain);
				}
				break;
			case NET.bye:
				if _sender == peer { scNetLost("left"); }
				break;
		}
	}
}

/// Apply the other player's commands in order. One that isn't legal yet (usually
/// because an animation from the last one is still playing here) waits; if it
/// still isn't legal after 10 seconds the games have drifted apart.
function scNetProcessInbox()
{
	with (obNet)
	{
		while (array_length(inbox) > 0)
		{
			var _cmd = inbox[0];
			//Wait until this game has reached the turn the command was given in
			var _sameTurn = !variable_struct_exists(_cmd, "turn") || _cmd.turn == obGameMaster.turnNumber;
			if _sameTurn && scCommandValid(_cmd)
			{
				array_delete(inbox, 0, 1);
				inboxWait = 0;
				scCommand(_cmd, true);
			}
			else
			{
				inboxWait++;
				if inboxWait > 600 { scNetLost("desync"); }
				break;
			}
		}
	}
}

/// Can the local player see what this command does? (Otherwise it plays silently.)
function scCommandSeen(_cmd)
{
	var _src = variable_global_exists("fogSources") ? global.fogSources : [];
	if variable_struct_exists(_cmd, "unit")
	{
		var _u = scUnitByUid(_cmd.unit);
		if _u != noone && (_u.visible || _u.fogMine) { return true; }
	}
	if variable_struct_exists(_cmd, "target")
	{
		var _t = scUnitByUid(_cmd.target);
		if _t != noone && _t.visible { return true; }
	}
	if variable_struct_exists(_cmd, "col")
	{
		if scFogSees(_src, scHexX(_cmd.col), scHexY(_cmd.col, _cmd.row)) { return true; }
	}
	if variable_struct_exists(_cmd, "base") { return true; } //Bases are always on screen
	return (_cmd.type == "endTurn" || _cmd.type == "upgrade");
}

/// Unlock a Steam achievement for _player, but only on that player's own machine.
function scAchieve(_name, _player)
{
	var _local = obGameMaster.localPlayer;
	if _local != noone && _player != _local { return; }
	if !steam_get_achievement(_name) { steam_set_achievement(_name); }
}

/// Start the match (the map screen's Start button; also run on the guest when the
/// host's match arrives).
function scMatchStart()
{
	if obGameMaster.turnNumber != 0 { return; }
	sfx(snFight);
	obJukebox.gameStart = true;
	audio_stop_sound(obJukebox.currentTrack);
	audio_play_sound_on(global.BgmEmitter, obJukebox.p1theme, true, 7);
	if obJukebox.p1theme != obJukebox.p2theme 
	{ 
		audio_play_sound_on(global.BgmEmitter, obJukebox.p2theme, true, 7);
		audio_sound_gain(obJukebox.p2theme, 0, 0);
	}
	obGameMaster.alarm[0] = 6;
}

/// The map screen's Start button.
function scMatchStartClick()
{
	if obGameMaster.turnNumber != 0 { return; }
	if instance_exists(obNet) && obNet.state == "setup"
	{
		scNetSendSnapshot();
		obNet.state = "match";
	}
	scMatchStart();
}

/// The title screen's Online button: centre, size.
function scNetButtonRect()
{
	return [960 - 96, 960 - 32, 960 + 96, 960 + 32];
}

/// Text for the online status screen.
function scNetText(_key)
{
	var _pt = (obGameMaster.lang == "brazilian");
	switch (_key)
	{
		case "button": return "Online";
		case "creating": return _pt ? "Criando sala..." : "Creating a lobby...";
		case "hosting": return _pt ? "Convide um amigo pelo overlay da Steam (Shift+Tab). Aguardando..." : "Invite a friend from the Steam overlay (Shift+Tab). Waiting for them to join...";
		case "joining": return _pt ? "Entrando na sala..." : "Joining the lobby...";
		case "waiting": return _pt ? "Conectado! Aguardando o anfitrião configurar a partida..." : "Connected! Waiting for the host to set up the match...";
		case "cancel": return _pt ? "Esc: cancelar" : "Esc: cancel";
		case "left": return _pt ? "Seu oponente saiu da partida." : "Your opponent left the match.";
		case "desync": return _pt ? "As partidas perderam a sincronia." : "The two games got out of sync.";
		case "nosteam": return _pt ? "A Steam não está disponível." : "Steam isn't available.";
		case "back": return _pt ? "Clique para voltar à tela inicial" : "Click to return to the title screen";
		case "theirTurn": return _pt ? "Vez do oponente" : "Opponent's turn";
		case "theirPick": return _pt ? "Aguardando o oponente escolher a facção do Defensor..." : "Waiting for your opponent to choose the Defender's faction...";
	}
	return "";
}

/// Map tile theme that goes with the Defender's faction (as on the faction screens).
function scFactionTileTheme(_faction)
{
	static _themes = { Empire: "grasslands", Clan: "dirt", Faeland: "faeland", Inferno: "scorched", Mountain: "snowy", Necropolis: "wasteland", Tower: "desert", Ziggurat: "swamp" };
	return _themes[$ _faction];
}

/// Guest: the Defender's faction has been chosen. Tell the host and go back to
/// waiting. Returns true if that happened (the caller then stops).
function scNetGuestPicked()
{
	if !instance_exists(obNet) || obNet.state != "picking" { return false; }
	scNetSend(NET.faction, obPlayer2.faction);
	obNet.state = "waiting";
	obGameMaster.activePlayer = obPlayer1;
	obInfo.toggle = true;
	obInfo.roomType = "menu";
	obAudioMaster.placement = "menu";
	room_goto(rmTitleScreen);
	return true;
}

/// Host: in VS setup and it's the guest's turn to pick a faction.
function scNetHostWaitingPick()
{
	return instance_exists(obNet) && obNet.state == "setup" && room == rmStartMenu && obGameMaster.activePlayer == obPlayer2;
}

/// True while menu buttons should ignore clicks: a lobby/status screen is up, or
/// the host is waiting for the guest's faction.
function scMenuLocked()
{
	if !instance_exists(obNet) { return false; }
	switch (obNet.state)
	{
		case "creating": case "hosting": case "joining": case "waiting": case "lost": case "nosteam": return true;
	}
	return scNetHostWaitingPick();
}