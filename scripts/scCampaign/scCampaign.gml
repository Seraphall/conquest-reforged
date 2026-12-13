/// Campaign levels as data, played by a campaign director.
///
/// A level listed in scCampaignLevel() is run the new way:
///  - Its enemy units are ordinary units (obGoblin, obCentaur...) owned by Player 2,
///    either placed in the room or spawned by a building. Each has a behaviour:
///      "path":  walk a named path of hexes, hitting anything in reach on the way;
///               at the end it keeps hitting what it reaches (usually your base)
///      "guard": stay put and hit anything in reach
///      "hunt":  go after your units like the vs AI bot does
///  - On the enemy turn the director plays them one action at a time through
///    scCommand, the same commands (and rules) a player uses, then ends the turn.
///    It reuses the vs AI bot's attack and move scoring (see scAI).
///  - Buildings spawn units from a cycle each enemy turn while they stand.
/// Hexes are [column, row] (see scHex), so moving a tile in the room editor
/// doesn't break anything. Every campaign level must be listed here: the director
/// is what ends the enemy turn.

/// The current room's level data, or undefined if it isn't a data level.
function scCampaignLevel()
{
	static _levels = undefined;
	if is_undefined(_levels)
	{
		_levels = {};
		//H1, Orcs in the Hills: destroy the Orcish Outpost (obOrcCampH1)
		_levels[$ "rmLevelH1"] = {
			//Paths end next to your base (at 10, 6). Two ground lanes: north through
			//the forest at (15, 6), south through the pass at (15, 8).
			paths: {
				laneN: [[16, 5], [15, 6], [14, 6], [13, 6], [12, 6], [11, 6]],
				laneS: [[17, 6], [17, 7], [16, 7], [15, 8], [14, 7], [13, 7], [12, 6], [11, 7]],
				//Harpies fly: around the north edge, around the south edge, or straight
				//over the mountains between the lanes
				harpyN: [[15, 5], [14, 4], [13, 5], [12, 5], [11, 6]],
				harpyS: [[17, 7], [16, 8], [15, 9], [14, 8], [13, 9], [12, 8], [11, 8], [11, 7]],
				harpyMid: [[16, 6], [15, 7], [14, 7], [13, 7], [12, 6], [11, 6]],
				ridge: [[12, 5], [11, 6]]
			},
			//"pair" units wait at the outpost for a second one, then split one down
			//each lane (alone after waiting pairWait enemy turns)
			pairLanes: ["laneN", "laneS"],
			pairWait: 3,
			//Units placed in the room: which hex, and what they do
			units: [
				{ at: [13, 5], behaviour: "path", path: "ridge" }, //cheeky: straight at your base
				{ at: [18, 6], behaviour: "guard" } //the Centaur holds the south pass (any unit not listed guards)
			],
			//Each enemy turn the outpost spawns, going through the list of turns in
			//order. A turn is a list of units; each unit is a list of options
			//[type, column, row, path], and the first option whose hex is free is used.
			//In place of a path, "guard", "hunt" or "pair" gives the unit that behaviour,
			//and a list of paths picks one of them at random.
			spawner: obOrcCampH1,
			spawns: [
				[ [["Goblin", 17, 6, "pair"], ["Goblin", 18, 5, "pair"], ["Goblin", 16, 5, "pair"]] ],
				[ [["Harpy", 16, 5, ["harpyN", "harpyS", "harpyMid"]], ["Goblin", 18, 5, "pair"], ["Goblin", 17, 6, "pair"]] ]
			]
		};
		//H2, the Orc War Camp: destroy the camp (obOrcCampH2) and the barracks
		_levels[$ "rmLevelH2"] = {
			//Paths end next to your base (at 10, 6)
			paths: {
				north: [[12, 4], [11, 5], [11, 6]],
				south: [[12, 8], [11, 8], [11, 7]],
				midN: [[15, 6], [14, 5], [13, 6], [12, 5], [11, 6]],
				midS: [[15, 7], [14, 7], [13, 7], [12, 7], [11, 7]],
				raid: [[15, 6], [14, 5], [13, 6], [12, 6], [11, 6]],
				harpyN: [[18, 4], [17, 4], [16, 4], [15, 5], [14, 4], [13, 4], [12, 4], [11, 5], [11, 6]],
				harpyS: [[18, 8], [17, 9], [16, 8], [15, 9], [14, 8], [13, 9], [12, 8], [11, 8], [11, 7]]
			},
			//The Centaurs, Shaman and Raider around the camp guard (not listed)
			units: [
				{ at: [13, 4], behaviour: "path", path: "north" },
				{ at: [13, 9], behaviour: "path", path: "south" }
			],
			spawner: obOrcCampH2,
			spawns: [
				[ [["Goblin", 16, 6, "midN"]], [["Goblin", 16, 7, "midS"]] ],
				[ [["Harpy", 18, 5, "harpyN"]], [["Harpy", 18, 7, "harpyS"]] ],
				[ [["Raider", 16, 6, "raid"], ["Raider", 16, 7, "midS"]] ]
			]
		};
		//H3, the Orc Stronghold: destroy the stronghold (obOrcStrongholdH3)
		_levels[$ "rmLevelH3"] = {
			//Paths end next to your base (at 10, 6)
			paths: {
				ridge: [[13, 5], [12, 5], [11, 6]],
				south: [[15, 7], [14, 6], [13, 7], [12, 7], [11, 7]],
				north: [[15, 7], [14, 6], [13, 6], [12, 6], [11, 6]],
				raidN: [[15, 7], [14, 6], [13, 6], [12, 5], [11, 6]],
				ogre: [[15, 7], [14, 6], [13, 7], [12, 6], [11, 7]],
				harpyN: [[15, 6], [14, 5], [13, 5], [12, 5], [11, 6]],
				harpyS: [[14, 8], [13, 8], [12, 7], [11, 7]]
			},
			//The Shamans, Centaurs, Troll, Ogre and the other Raider guard (not listed)
			units: [
				{ at: [14, 4], behaviour: "path", path: "ridge" }
			],
			spawner: obOrcStrongholdH3,
			spawns: [
				[ [["Raider", 16, 7, "south"]] ],
				[ [["Harpy", 15, 9, "harpyS"]], [["Goblin", 16, 7, "south"]], [["Harpy", 16, 6, "harpyN"]] ],
				[ [["Ogre", 16, 7, "ogre"]] ],
				[ [["Harpy", 15, 9, "harpyS"]], [["Goblin", 16, 7, "north"]], [["Harpy", 16, 6, "harpyN"]] ],
				[ [["Raider", 16, 7, "raidN"]] ]
			]
		};
		//H4, Treacherous Territory: get Ryelius to the destination (obDestinationH4)
		//alive. The undead march on your base and ambush the way through the swamp.
		_levels[$ "rmLevelH4"] = {
			//Paths end next to your base (at 10, 6)
			paths: {
				slasherA: [[12, 5], [11, 6]],
				slasherB: [[11, 7]],
				slasherC: [[12, 6], [11, 7]],
				north: [[13, 5], [12, 5], [11, 6]],
				middle: [[14, 5], [14, 6], [13, 7], [12, 6], [11, 6]],
				south: [[14, 6], [13, 7], [12, 7], [11, 7]],
				stalkerN: [[14, 5], [13, 5], [12, 5], [11, 6]],
				slither: [[17, 5], [16, 4], [15, 5], [14, 5], [13, 5], [12, 5], [11, 6]],
				wurm: [[14, 6], [13, 7], [12, 6], [11, 6]]
			},
			//The Shooters, Wurms, Dreadfangs, Mancers and the two Slashers by the
			//destination guard (not listed)
			units: [
				{ at: [13, 5], behaviour: "path", path: "slasherA" },
				{ at: [11, 8], behaviour: "path", path: "slasherB" },
				{ at: [13, 7], behaviour: "path", path: "slasherC" },
				{ at: [15, 5], behaviour: "path", path: "stalkerN" },
				{ at: [18, 4], behaviour: "path", path: "slither" }
			],
			spawner: obDestinationH4,
			spawns: [
				[ [["Slasher", 14, 4, "north"]], [["Slasher", 14, 5, "south"]], [["Slasher", 15, 5, "middle"]] ],
				[ [["Stalker", 15, 7, "south"]] ],
				[ [["Slitherfang", 18, 4, "slither"]] ],
				[ [["Stalker", 15, 5, "stalkerN"]] ],
				//The Shooters and Wurms come back to their posts
				[ [["Shooter", 14, 7, "guard"]], [["Shooter", 13, 8, "guard"]], [["Shooter", 12, 8, "guard"]],
				  [["Shooter", 14, 8, "guard"]], [["Shooter", 13, 9, "guard"]] ],
				[ [["Wurm", 12, 4, "guard"]], [["Wurm", 13, 4, "guard"]], [["Wurm", 13, 6, "guard"]],
				  [["Wurm", 16, 5, "guard"]], [["Wurm", 15, 8, "guard"]], [["Wurm", 18, 6, "guard"]] ],
				[ [["MegaWurm", 15, 7, "wurm"]] ]
			]
		};
		//H5 isn't built yet: no enemy units or spawns, so the enemy turn just ends
		_levels[$ "rmLevelH5"] = {
			paths: {},
			units: []
		};
	}
	var _l = _levels[$ room_get_name(room)];
	return is_struct(_l) ? _l : undefined;
}

/// True in a campaign level run by the director.
function scCampaignActive()
{
	return obGameMaster.gameType == "SP" && !is_undefined(scCampaignLevel());
}

/// Make _u one of Player 2's campaign units with a behaviour.
function scCampaignAdopt(_u, _behaviour, _path)
{
	_u.pController = obPlayer2;
	_u.npc = true;
	_u.image_xscale = -1;
	_u.aiBehaviour = _behaviour;
	_u.aiPath = _path;
	_u.aiStep = 0; //next waypoint on the path
	_u.aiWaited = 0; //enemy turns spent waiting ("pair")
}

/// "pair" units wait at their building for a partner, then split one down each of
/// the level's pairLanes. One left waiting pairWait enemy turns goes alone.
/// Runs once at the start of each enemy turn, after the spawns.
function scCampaignPairUp(_l)
{
	if !variable_struct_exists(_l, "pairLanes") { return; }
	var _waiting = [];
	with (obAbsoluteUnit)
	{
		if pController == obPlayer2 && dying == false && variable_instance_exists(id, "aiBehaviour") && aiBehaviour == "pair"
		{
			array_push(_waiting, id);
		}
	}
	var _lanes = _l.pairLanes;
	var _wait = variable_struct_exists(_l, "pairWait") ? _l.pairWait : 3;
	while (array_length(_waiting) >= 2)
	{
		var _a = array_shift(_waiting), _b = array_shift(_waiting);
		if _b.y < _a.y { var _t = _a; _a = _b; _b = _t; } //the higher one takes the first lane
		_a.aiBehaviour = "path"; _a.aiPath = _lanes[0]; _a.aiStep = 0;
		_b.aiBehaviour = "path"; _b.aiPath = _lanes[1 mod array_length(_lanes)]; _b.aiStep = 0;
	}
	if array_length(_waiting) == 1
	{
		var _u = _waiting[0];
		_u.aiWaited++;
		if _u.aiWaited > _wait
		{
			_u.aiBehaviour = "path";
			_u.aiPath = _lanes[obGameMaster.campTurn mod array_length(_lanes)];
			_u.aiStep = 0;
		}
	}
}

/// obGameMaster Room Start: set up the level's units (not after loading a save,
/// which already holds them).
function scCampaignRoomStart(_loaded)
{
	if !scCampaignActive() { return; }
	obGameMaster.campTurn = _loaded ? obGameMaster.campTurn : 0;
	if _loaded { return; }
	var _l = scCampaignLevel();
	with (obAbsoluteUnit)
	{
		if pController == obPlayer1 { continue; }
		var _c = scHexCol(x), _r = scHexRow(x, y);
		var _beh = "guard", _path = "";
		for (var i = 0; i < array_length(_l.units); i++)
		{
			var _e = _l.units[i];
			if _e.at[0] == _c && _e.at[1] == _r
			{
				_beh = _e.behaviour;
				if variable_struct_exists(_e, "path") { _path = _e.path; }
			}
		}
		scCampaignAdopt(id, _beh, _path);
	}
}

/// Spawn this enemy turn's units, if the spawner still stands.
function scCampaignSpawn(_l)
{
	if !variable_struct_exists(_l, "spawns") || array_length(_l.spawns) == 0 { return; }
	if !instance_exists(_l.spawner) { return; }
	var _b = instance_find(_l.spawner, 0);
	if variable_instance_exists(_b, "dead") && _b.dead == true { return; }
	var _turn = _l.spawns[obGameMaster.campTurn mod array_length(_l.spawns)];
	var _used = [];
	for (var g = 0; g < array_length(_turn); g++)
	{
		var _opts = _turn[g];
		for (var i = 0; i < array_length(_opts); i++)
		{
			var _o = _opts[i];
			var _t = scHexTileAt(_o[1], _o[2]);
			if _t == noone || _t.occupied == true || _t.occupier != noone { continue; }
			if array_contains(_used, _t) { continue; } //taken by this turn's spawn
			var _obj = asset_get_index("ob" + string_replace_all(_o[0], " ", ""));
			if _obj == -1 { continue; }
			var _u = instance_create_depth(_t.x, _t.y, 0, _obj);
			var _how = _o[3];
			if is_array(_how) { _how = _how[scRoll(0, array_length(_how) - 1)]; } //one of several paths
			if _how == "guard" || _how == "hunt" || _how == "pair" { scCampaignAdopt(_u, _how, ""); }
			else { scCampaignAdopt(_u, "path", _how); }
			_u.visible = false; //until the fog update says otherwise
			array_push(_used, _t);
			break;
		}
	}
}

/// Called every step by obGameMaster: play the enemy turn.
function scCampaignStep()
{
	if !scCampaignActive() { return; }
	if !scAiReady(obPlayer2, false) { return; }
	var _gm = obGameMaster;
	if _gm.aiFresh
	{
		//First action of the turn: buildings spawn
		_gm.aiFresh = false;
		scCampaignSpawn(scCampaignLevel());
		scCampaignPairUp(scCampaignLevel());
		_gm.campTurn++;
		_gm.aiWait = 15;
		return;
	}
	if scCampaignAct() { _gm.aiWait = 15; return; }
	scCommand({ type: "endTurn", seat: 1 });
}

/// One enemy action. True if something was done.
function scCampaignAct()
{
	var _ctx = scAiContext(obPlayer2, 1);
	var _l = scCampaignLevel();
	if scAiBestAttack(_ctx) { return true; }
	if scAiHeal(_ctx) { return true; }
	//Path walkers: one hex towards their next waypoint
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if !variable_instance_exists(_u, "aiBehaviour") || _u.aiBehaviour != "path" { continue; }
		if _u.moves < 1 || _u.moving == true { continue; }
		var _path = _l.paths[$ _u.aiPath];
		if is_undefined(_path) { continue; }
		//Skip waypoints already reached
		var _c = scHexCol(_u.x), _r = scHexRow(_u.x, _u.y);
		for (var k = 0; k < array_length(_path); k++)
		{
			if _path[k][0] == _c && _path[k][1] == _r { _u.aiStep = max(_u.aiStep, k + 1); }
		}
		if _u.aiStep >= array_length(_path) { continue; } //at the end: just hits what it reaches
		var _goal = _path[_u.aiStep];
		var _step = scCampaignStepTo(_u, _goal[0], _goal[1], _ctx.map);
		if is_array(_step) && scAiTry({ type: "move", seat: 1, unit: _u.uid, col: _step[0], row: _step[1] }) { return true; }
	}
	//Hunters: the bot's move scoring
	var _hunters = [];
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if variable_instance_exists(_u, "aiBehaviour") && _u.aiBehaviour == "hunt" { array_push(_hunters, _u); }
	}
	if array_length(_hunters) > 0
	{
		_ctx.mode = "attack";
		_ctx.mine = _hunters;
		if scAiBestMove(_ctx) { return true; }
	}
	return false;
}

/// First hex [col, row] of the shortest walk from _u to hex (_gc, _gr), over empty
/// tiles it can stand on (and not into deploy zones); undefined if there's no way
/// or it's already there. If the goal itself is taken, it heads for the closest
/// reachable tile instead.
function scCampaignStepTo(_u, _gc, _gr, _map)
{
	var _c0 = scHexCol(_u.x), _r0 = scHexRow(_u.x, _u.y);
	if _c0 == _gc && _r0 == _gr { return undefined; }
	var _gx = scHexX(_gc), _gy = scHexY(_gc, _gr);
	var _bestD = scHexDistanceXY(_u.x, _u.y, _gx, _gy), _bestFirst = undefined, _bestSteps = 0;
	var _seen = {};
	_seen[$ string(_c0) + "," + string(_r0)] = true;
	var _queue = [[_c0, _r0, undefined, 0]];
	var _head = 0;
	while (_head < array_length(_queue) && _head < 400)
	{
		var _n = _queue[_head]; _head++;
		var _adj = scAiNeighbours(_n[0], _n[1], _map);
		for (var a = 0; a < array_length(_adj); a++)
		{
			var _t = _adj[a];
			var _c = scHexCol(_t.x), _r = scHexRow(_t.x, _t.y);
			var _key = string(_c) + "," + string(_r);
			if variable_struct_exists(_seen, _key) { continue; }
			_seen[$ _key] = true;
			if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
			if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
			var _first = is_undefined(_n[2]) ? [_c, _r] : _n[2];
			var _steps = _n[3] + 1;
			var _d = scHexDistanceXY(_t.x, _t.y, _gx, _gy);
			if _d < _bestD || (_d == _bestD && !is_undefined(_bestFirst) && _steps < _bestSteps)
			{
				_bestD = _d; _bestFirst = _first; _bestSteps = _steps;
			}
			if _d == 0 { return _first; }
			array_push(_queue, [_c, _r, _first, _steps]);
		}
	}
	return _bestFirst;
}