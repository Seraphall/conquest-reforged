/// Save / Load System
/// Replaces the deprecated game_save()/game_load().
///
/// How it works:
///  - scCaptureState() takes a snapshot of every instance in the current room (plus the
///    persistent controllers like obGameMaster/obPlayer1/obPlayer2) and returns it as a struct.
///  - scSaveGame(file) writes that snapshot to disk as JSON. scLoadGame(file) reads it back.
///  - scBeginLoad(state) goes to the saved room; obGameMaster's Room Start event then calls
///    scRestoreState(state), which recreates/updates every instance and deletes the extras.
///  - Instance references (selectedUnit, occupier, targetTile...) and asset references
///    (pController = obPlayer2, p1theme = snSomething...) are stored by id/name and remapped on load.
///  - Player preferences (volume, music on/off, language) are never overwritten by a load.

#macro SAVE_VERSION 1

/// Variables that are preferences, not game state: never restored from a save
function __scSaveSkipVars(_objName)
{
	switch (_objName)
	{
		case "obGameMaster":  return ["sfxVol", "bgmVol", "lang", "confirmAction", "localPlayer", "handoff", "handoffReady", "cursorSprite", "aiTurn", "aiTried", "aiWait", "aiBusy", "aiFresh"];
		case "obJukebox":     return ["on"];
		case "obMusicToggle": return ["bv"];
		case "obSFXToggle":   return ["sv"];
	}
	return [];
}

/// Objects that are never saved or touched by a load (Steamworks demo / helper objects)
function __scSaveSkipObject(_objName)
{
	return string_pos("Obj_Steam", _objName) == 1 || string_pos("obj_gm_", _objName) == 1 || _objName == "obNet";
}

/// Turn a ref (instance or asset) into something JSON can hold
function __scEncodeRef(_v)
{
	var _parts = string_split(string(_v), " "); // e.g. "ref instance 100123" / "ref object obPlayer2"
	if (array_length(_parts) < 3) { return undefined; }
	var _type = _parts[1];
	var _val = _parts[2];
	if (_type == "instance") { return { __inst : real(_val) }; }

	var _name = _val;
	if (string_digits(_val) == _val) // Runtime printed an index instead of a name
	{
		switch (_type)
		{
			case "object": _name = object_get_name(_v); break;
			case "sprite": _name = sprite_get_name(_v); break;
			case "sound":  _name = audio_get_name(_v);  break;
			case "room":   _name = room_get_name(_v);   break;
			case "font":   _name = font_get_name(_v);   break;
			case "script": _name = script_get_name(_v); break;
			default: return undefined;
		}
	}
	return { __asset : _name };
}

/// Make any value JSON-safe
function __scEncode(_v)
{
	if (is_method(_v)) { return undefined; }
	if (is_array(_v))
	{
		var _n = array_length(_v);
		var _out = array_create(_n);
		for (var i = 0; i < _n; i++) { _out[i] = __scEncode(_v[i]); }
		return _out;
	}
	if (typeof(_v) == "ref") { return __scEncodeRef(_v); }
	if (is_struct(_v))
	{
		// An instance stored as a struct (e.g. selectedUnit = self)
		try
		{
			var _iid = _v.id;
			if (instance_exists(_iid)) { return __scEncodeRef(_iid); }
		}
		catch (_e) {}
		var _names = variable_struct_get_names(_v);
		var _s = {};
		for (var i = 0; i < array_length(_names); i++) { _s[$ _names[i]] = __scEncode(_v[$ _names[i]]); }
		return _s;
	}
	if (is_ptr(_v)) { return undefined; }
	return _v; // number, string, bool, undefined
}

/// Turn a saved value back into a live one. _map: old instance id (string) -> new instance
function __scDecode(_v, _map)
{
	if (is_array(_v))
	{
		var _n = array_length(_v);
		var _out = array_create(_n);
		for (var i = 0; i < _n; i++) { _out[i] = __scDecode(_v[i], _map); }
		return _out;
	}
	if (is_struct(_v))
	{
		if (variable_struct_exists(_v, "__inst"))
		{
			var _key = string(_v.__inst);
			if (variable_struct_exists(_map, _key)) { return _map[$ _key]; }
			return noone; //Refers to something that no longer exists
		}
		if (variable_struct_exists(_v, "__asset")) { return asset_get_index(_v.__asset); }
		var _names = variable_struct_get_names(_v);
		var _s = {};
		for (var i = 0; i < array_length(_names); i++) { _s[$ _names[i]] = __scDecode(_v[$ _names[i]], _map); }
		return _s;
	}
	if (is_ptr(_v)) { return undefined; } // JSON null
	return _v;
}

/// Snapshot the whole game into a struct
function scCaptureState()
{
	var _state = {
		version   : SAVE_VERSION,
		room      : room_get_name(room),
		turnTime  : global.turnTime,
		gameRandom: variable_global_exists("gameRandomState") ? global.gameRandomState : undefined,
		nextUnitUid: variable_global_exists("nextUnitUid") ? global.nextUnitUid : undefined,
		stats     : scStatsForSave(), //match stats so far (see scStats)
		background: undefined,
		instances : []
	};

	//Room background (randomized in the room creation code)
	var _lay = layer_get_id("Background");
	if (_lay != -1)
	{
		var _bg = layer_background_get_id(_lay);
		if (_bg != -1) { _state.background = sprite_get_name(layer_background_get_sprite(_bg)); }
	}

	var _list = _state.instances;
	with (all)
	{
		var _objName = object_get_name(object_index);
		if (__scSaveSkipObject(_objName)) { continue; }

		var _alarms = array_create(12);
		for (var a = 0; a < 12; a++) { _alarms[a] = alarm[a]; }

		var _rec = {
			obj        : _objName,
			id         : real(__scEncodeRef(id).__inst),
			persistent : persistent,
			x : x, y : y, depth : depth,
			sprite     : sprite_exists(sprite_index) ? sprite_get_name(sprite_index) : undefined,
			image_index  : image_index,
			image_speed  : image_speed,
			image_xscale : image_xscale,
			image_yscale : image_yscale,
			image_angle  : image_angle,
			image_alpha  : image_alpha,
			image_blend  : image_blend,
			visible    : visible,
			direction  : direction,
			speed      : speed,
			alarms     : _alarms,
			vars       : {}
		};

		var _skip = __scSaveSkipVars(_objName);
		var _names = variable_instance_get_names(id);
		for (var i = 0; i < array_length(_names); i++)
		{
			var _n = _names[i];
			if (array_contains(_skip, _n)) { continue; }
			_rec.vars[$ _n] = __scEncode(variable_instance_get(id, _n));
		}
		array_push(_list, _rec);
	}
	return _state;
}

/// Apply a snapshot to the current room. Called from obGameMaster's Room Start event.
function scRestoreState(_state)
{
	var _records = _state.instances;
	var _n = array_length(_records);
	var _targets = array_create(_n, noone);
	var _map = {};        // old id -> instance
	var _kept = {};       // ids that stay
	var _savedPersist = {}; // persistent object names in the save
	var _persistCount = {};

	//Every instance that exists right now, by id number (room-placed instances keep their ids)
	var _byId = {};
	with (all) { _byId[$ string(real(__scEncodeRef(id).__inst))] = id; }
	var _names0 = variable_struct_get_names(_byId);
	for (var i = 0; i < array_length(_names0); i++) { _map[$ _names0[i]] = _byId[$ _names0[i]]; }

	//Stop menu music if we're loading into a game from the menus (not when coming
	//back from the Guide: that is the same screen, so its music keeps playing)
	var _guideReturn = variable_global_exists("guideReturn") && global.guideReturn;
	global.guideReturn = false;
	if (!_guideReturn) { with (obJukebox) { if (gameStart == false) { audio_stop_sound(currentTrack); } } }

	//Pass 1: persistent controllers (obGameMaster, obPlayer1/2...) - matched by object
	for (var i = 0; i < _n; i++)
	{
		var _r = _records[i];
		if (!_r.persistent) { continue; }
		var _obj = asset_get_index(_r.obj);
		if (_obj == -1 || !object_exists(_obj)) { continue; }
		_savedPersist[$ _r.obj] = true;
		var _k = variable_struct_exists(_persistCount, _r.obj) ? _persistCount[$ _r.obj] : 0;
		_persistCount[$ _r.obj] = _k + 1;
		var _inst = instance_find(_obj, _k);
		if (_inst == noone) { _inst = instance_create_depth(_r.x, _r.y, _r.depth, _obj); }
		_targets[i] = _inst;
		_map[$ string(_r.id)] = _inst;
		_kept[$ string(real(__scEncodeRef(_inst.id).__inst))] = true;
	}

	//Pass 2: room instances - reuse the room-placed instance with the same id, otherwise create it
	for (var i = 0; i < _n; i++)
	{
		var _r = _records[i];
		if (_r.persistent) { continue; }
		var _obj = asset_get_index(_r.obj);
		if (_obj == -1 || !object_exists(_obj)) { continue; }
		var _inst = noone;
		var _key = string(_r.id);
		if (variable_struct_exists(_byId, _key) && !variable_struct_exists(_kept, _key))
		{
			var _existing = _byId[$ _key];
			if (instance_exists(_existing) && !_existing.persistent)
			{
				_inst = _existing;
				if (_inst.object_index != _obj) { with (_inst) { instance_change(_obj, false); } }
			}
		}
		if (_inst == noone) { _inst = instance_create_depth(_r.x, _r.y, _r.depth, _obj); }
		_targets[i] = _inst;
		_map[$ string(_r.id)] = _inst;
		_kept[$ string(real(__scEncodeRef(_inst.id).__inst))] = true;
	}

	//Pass 3: remove anything that wasn't in the save (killed units, spent buttons, duplicates...)
	var _remove = [];
	with (all)
	{
		var _objName = object_get_name(object_index);
		if (__scSaveSkipObject(_objName)) { continue; }
		if (variable_struct_exists(_kept, string(real(__scEncodeRef(id).__inst)))) { continue; }
		if (persistent && !variable_struct_exists(_savedPersist, _objName)) { continue; }
		array_push(_remove, id);
	}
	for (var i = 0; i < array_length(_remove); i++) { instance_destroy(_remove[i], false); } // false = skip Destroy events

	//Pass 4: copy the saved values onto the instances
	for (var i = 0; i < _n; i++)
	{
		var _inst = _targets[i];
		if (_inst == noone || !instance_exists(_inst)) { continue; }
		var _r = _records[i];
		with (_inst)
		{
			persistent = _r.persistent;
			x = _r.x;
			y = _r.y;
			depth = _r.depth;
			if (is_string(_r.sprite)) { sprite_index = asset_get_index(_r.sprite); }
			image_index  = _r.image_index;
			image_speed  = _r.image_speed;
			image_xscale = _r.image_xscale;
			image_yscale = _r.image_yscale;
			image_angle  = _r.image_angle;
			image_alpha  = _r.image_alpha;
			image_blend  = _r.image_blend;
			visible      = _r.visible;
			direction    = _r.direction;
			speed        = _r.speed;
			for (var a = 0; a < 12; a++) { alarm[a] = _r.alarms[a]; }

			var _skip = __scSaveSkipVars(_r.obj);
			var _names = variable_struct_get_names(_r.vars);
			for (var v = 0; v < array_length(_names); v++)
			{
				if (array_contains(_skip, _names[v])) { continue; }
				variable_instance_set(id, _names[v], __scDecode(_r.vars[$ _names[v]], _map));
			}
		}
	}

	//Globals and room visuals
	if (variable_struct_exists(_state, "turnTime")) { global.turnTime = _state.turnTime; }
	if (variable_struct_exists(_state, "gameRandom") && is_numeric(_state.gameRandom)) { scRandomSeed(_state.gameRandom); }
	if (variable_struct_exists(_state, "nextUnitUid") && is_numeric(_state.nextUnitUid)) { global.nextUnitUid = _state.nextUnitUid; }
	if (is_string(_state.background))
	{
		var _lay = layer_get_id("Background");
		if (_lay != -1)
		{
			var _bg = layer_background_get_id(_lay);
			if (_bg != -1) { layer_background_sprite(_bg, asset_get_index(_state.background)); }
		}
	}
	if (instance_exists(obGameMaster)) { scAiAfterLoad(); }
	scStatsAfterLoad(_state); //match stats: carry on with the saved match's
	if (instance_exists(obGameMaster) && obGameMaster.activePlayer != noone && instance_exists(obGameMaster.activePlayer))
	{
		scSetCursor(obGameMaster.activePlayer.faction);
	}
}

/// Go to the saved room and restore it there (obGameMaster Room Start finishes the job)
function scBeginLoad(_state)
{
	if (!is_struct(_state) || !variable_struct_exists(_state, "room")) { return false; }
	var _rm = asset_get_index(_state.room);
	if (_rm == -1 || !room_exists(_rm)) { return false; }
	global.pendingLoad = _state;
	if (_rm == room) { room_restart(); }
	else { room_goto(_rm); }
	return true;
}

/// Multiplayer save slot file: vs AI games have their own slots (aiN.json),
/// Local and online games share saveN.json.
function scMpSaveFile(_slot)
{
	return (scAiActive() ? "ai" : "save") + string(_slot) + ".json";
}

/// The file the Load button of _slot reads on the VS menu: this mode's own slot
/// (scMpSaveFile), or, if that slot is empty, the other mode's (a vs AI save
/// loaded from the Local menu still plays vs AI: the save says so). Online only
/// ever loads its own slot.
function scMpLoadFile(_slot)
{
	var _file = scMpSaveFile(_slot);
	if file_exists(_file) || scNetConnected() { return _file; }
	var _other = (scAiActive() ? "save" : "ai") + string(_slot) + ".json";
	return file_exists(_other) ? _other : _file;
}

/// Write the current game to a file. Returns true on success.
function scSaveGame(_file)
{
	var _json = json_stringify(scCaptureState());
	var _buf = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	buffer_write(_buf, buffer_string, _json);
	buffer_save(_buf, _file);
	buffer_delete(_buf);
	return true;
}

/// Read a save file and start loading it. Returns false if the file is missing or unreadable.
function scLoadGame(_file)
{
	if (!file_exists(_file)) { return false; }
	var _buf = buffer_load(_file);
	if (_buf == -1) { return false; }
	var _json = buffer_read(_buf, buffer_string);
	buffer_delete(_buf);
	var _state = undefined;
	try { _state = json_parse(_json); }
	catch (_e) { return false; }
	//Online host: once loaded, send it to the guest (obGameMaster Room Start)
	global.netHostLoad = instance_exists(obNet) && obNet.state == "setup";
	var _ok = scBeginLoad(_state);
	if !_ok { global.netHostLoad = false; }
	return _ok;
}

/// Go back to the title screen with a completely fresh game (replaces manual teardown)
function scRestartGame()
{
	scStatsAbandon(); //match stats: save the match being left
	if (instance_exists(obNet)) { scNetLeave(); }
	audio_stop_all();
	global.pendingLoad = undefined;
	game_restart();
}
