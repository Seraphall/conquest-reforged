/// The tutorial: short lessons, each in its own room, that replace the Guide's
/// "how to play" pages.
///
/// A lesson room is a campaign level (listed in scCampaignLevel() with tutorial: n),
/// so the campaign director plays the enemy side and every rule is the real one.
/// On top of that, obTutorial runs the lesson's steps:
///  - Each step shows a line of coach text (see scText) in the coach panel, and can
///    point at hexes, units or objects with a pulsing outline and an arrow.
///  - A step ends when its done() check comes true (a unit reached a hex, the turn
///    ended, the base took a hit...), or on Next for a step with next: true.
///  - While a step is open, only the commands its allow(cmd) accepts go through
///    (scCommandValid asks scTutorialAllows), so the player can't wander off. A step
///    with no allow lets no commands through. Selecting units is never blocked.
///  - skip() true jumps over a step (e.g. "strike again" when the first hit won).
///  - enter() runs once when the step opens, on your turn (e.g. select a unit).
///  - onCmd(cmd) runs just before one of your allowed commands is carried out (used to
///    line up forced rolls, see scRollForce).
///  - fail() true stops the lesson: the panel shows failText and only Restart lesson
///    and Skip lesson are left (e.g. the unit you had to keep alive died).
///  - show() can point at { hex: [c, r] }, { hexes: [[c, r], ...] }, { unit: "Name" }
///    (yours), { foe: [c, r] } or { foe: "Name" } (the enemy's), { obj: object },
///    { ring: "Name" } (the hexes your ranged unit can shoot), { vision: true }
///    (every hex your units can see) and { energy: true } (your Energy pips).
///  - least: n keeps a step up for at least n frames, so its text can be read (the
///    enemy's turn passes at once when it has no units).
/// The panel always has Restart, Skip and Exit (back to the title screen). The last step's button is
/// Finish, which ends the lesson with the victory banner and goes on to the next one
/// (after the last lesson: back to the title screen).
/// Lessons 1 to 8 are each in their own room (rmTutorial1 to 8). Lesson 9 is a real
/// vs AI match on The Outback: it has hints instead of steps, each shown once in a box
/// in the middle of the screen when its when() first comes true.
/// No hover anywhere: everything works with left clicks only (room for a mobile port).

#macro TUT_HOLD 30 //frames between a step coming true and the next one showing
#macro TUT_GOLD #FFD24A //what the coach points at
#macro TUT_ORANGE #E86A17 //the coach panel (the Attacker's colour)

/// True in a tutorial lesson room (lessons 1 to 8; lesson 9 is played on The Outback).
function scTutorialRoom()
{
	return scTutorialRoomOf(scTutorialLessonOf(room)) != -1;
}

/// The room of lesson _n, or -1 if there is no such lesson room.
function scTutorialRoomOf(_n)
{
	switch (_n)
	{
		case 1: return rmTutorial1;
		case 2: return rmTutorial2;
		case 3: return rmTutorial3;
		case 4: return rmTutorial4;
		case 5: return rmTutorial5;
		case 6: return rmTutorial6;
		case 7: return rmTutorial7;
		case 8: return rmTutorial8;
	}
	return -1;
}

/// The lesson played in room _rm, or 0.
function scTutorialLessonOf(_rm)
{
	switch (_rm)
	{
		case rmTutorial1: return 1;
		case rmTutorial2: return 2;
		case rmTutorial3: return 3;
		case rmTutorial4: return 4;
		case rmTutorial5: return 5;
		case rmTutorial6: return 6;
		case rmTutorial7: return 7;
		case rmTutorial8: return 8;
	}
	return 0;
}

/// The steps of lesson _n (see the top of this script), or undefined.
function scTutorialLesson(_n)
{
	switch (_n)
	{
		case 1: return scTutorialLesson1();
		case 2: return scTutorialLesson2();
		case 3: return scTutorialLesson3();
		case 4: return scTutorialLesson4();
		case 5: return scTutorialLesson5();
		case 6: return scTutorialLesson6();
		case 7: return scTutorialLesson7();
		case 8: return scTutorialLesson8();
		case 9: return scTutorialLesson9();
	}
	return undefined;
}

/// Start lesson _n from anywhere: the title screen button, Restart lesson, Skip
/// lesson, or the end of the lesson before. No lesson _n: back to the title screen.
function scTutorialStart(_n)
{
	if _n == 9 { scTutorialStartMatch(); return; }
	var _rm = scTutorialRoomOf(_n);
	if _rm == -1 { scRestartGame(); return; }
	scTutorialReset(_n);
	obGameMaster.gameType = "SP";
	obGameMaster.alarm[0] = 1; //turn 1 starts in the lesson room
	scMenuUi("game", "game");
	room_goto(_rm);
}

/// Lesson 9: a vs AI match on The Outback against the Easy bot (Empire vs Clan),
/// started as soon as the room opens (scTutorialRoomStart), with the coach's hints.
function scTutorialStartMatch()
{
	scTutorialReset(9);
	var _gm = obGameMaster;
	_gm.gameType = "MP";
	_gm.localPlayer = obPlayer1;
	_gm.aiPlayer = obPlayer2;
	_gm.aiLevel = 1;
	_gm.tutorialMatch = true;
	//A standard match: the default settings, whatever the options screen was left on
	_gm.pHealth = 10;
	_gm.pEnergy = 10;
	_gm.pCharge = 5;
	_gm.commanderOn = true;
	_gm.upgradesOn = true;
	_gm.limitTurns = false;
	_gm.suddenDeath = false;
	_gm.t1Limit = 9;
	_gm.t2Limit = 5;
	_gm.t3Limit = 3;
	with (obJukebox) { scPlayerTheme(obPlayer1); scPlayerTheme(obPlayer2); }
	scMenuUi("game", "game");
	room_goto(rmTheOutback);
}

/// Both players and the game back to a fresh start for lesson _n.
function scTutorialReset(_n)
{
	scLevelCleanUp();
	with (obPlayer1) { scTutorialResetPlayer(); faction = "Empire"; }
	with (obPlayer2) { scTutorialResetPlayer(); faction = "Clan"; }
	var _gm = obGameMaster;
	_gm.mission = "T" + string(_n);
	_gm.tutorialLesson = _n;
	_gm.tutorialMatch = false;
	_gm.tileTheme = "dirt";
	_gm.activePlayer = obPlayer1;
	_gm.localPlayer = noone;
	_gm.aiPlayer = noone;
	_gm.turnNumber = 0;
	_gm.campTurn = 0;
	_gm.aiTurn = -1;
	_gm.aiFresh = false;
	_gm.aiWait = 0;
	_gm.t1Up = false;
	_gm.t2Up = false;
	_gm.t3Up = false;
	_gm.limitTrig = false;
	_gm.suddenTrig = false;
	_gm.deployment = false;
	_gm.confirmAction = "none";
	scRollForce([]);
	scSetCursor("Empire");
}

/// Run in a player object: back to a fresh start (no units, energy or upgrades).
function scTutorialResetPlayer()
{
	turnCount = 0;
	enMa = 0;
	enTo = 0;
	enAv = 0;
	selecting = false;
	selectedUnit = noone;
	deployingUnit = "none";
	command = false;
	T1Count = 0;
	T2Count = 0;
	T3Count = 0;
	T1AUp = false;
	T1BUp = false;
	T1CUp = false;
	T2AUp = false;
	T2BUp = false;
	T3AUp = false;
	T3BUp = false;
}

/// obGameMaster Room Start: in a lesson room, switch the fog as the lesson says, set
/// the lesson's starting turn and energy, and start the coach. Lesson 9: start the match.
function scTutorialRoomStart()
{
	var _gm = obGameMaster;
	_gm.fogOff = false;
	//Lesson 9 (vs AI on The Outback): straight into the match, with the coach's hints
	if _gm.tutorialMatch
	{
		_gm.tutorialMatch = false;
		if !instance_exists(obTutorial) { instance_create_depth(0, 0, -12000, obTutorial); }
		scMatchStart();
		return;
	}
	if !scCampaignActive() { return; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "tutorial") { return; }
	if variable_struct_exists(_l, "fog") && _l.fog == false { _gm.fogOff = true; }
	_gm.tutorialLesson = _l.tutorial;
	//Max Energy from the room's pEnergy now: turn 1 (obGameMaster Alarm_0) starts
	//before the players' Step would set it, and would grant nothing
	obPlayer1.enMa = _gm.pEnergy;
	obPlayer2.enMa = _gm.pEnergy;
	//Lesson 8 starts late in a match: the turn (obGameMaster Alarm_0 adds the 1, and
	//each player's turn count), and Energy at its cap
	if variable_struct_exists(_l, "startTurn") && _gm.turnNumber == 0
	{
		_gm.turnNumber = _l.startTurn - 1;
		obPlayer1.turnCount = (_l.startTurn - 1) div 2;
		obPlayer2.turnCount = (_l.startTurn - 1) div 2;
	}
	if variable_struct_exists(_l, "startEnergy")
	{
		obPlayer1.enTo = _l.startEnergy;
		obPlayer1.enAv = _l.startEnergy;
	}
	if !instance_exists(obTutorial) { instance_create_depth(0, 0, -12000, obTutorial); }
}

/// scCommandValid: may the player do this right now? (Always yes outside a lesson,
/// and for the enemy side.)
function scTutorialAllows(_cmd)
{
	if !instance_exists(obTutorial) || _cmd.seat != 0 { return true; }
	return obTutorial.allows(_cmd);
}

/// scCommand: one of your commands is about to be carried out (the step's onCmd).
function scTutorialOnCommand(_cmd)
{
	if !instance_exists(obTutorial) || _cmd.seat != 0 { return; }
	obTutorial.onCommand(_cmd);
}

/// scInputLocked: the mouse is over the coach panel, so the board under it ignores
/// the click.
function scTutorialPanelHit()
{
	if !instance_exists(obTutorial) { return false; }
	var _r = obTutorial.panel;
	return point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]);
}

// --- progress and the end of the tutorial

/// Which lessons you've finished: an array of 9 bools, kept in tutorial.json in the save
/// folder (read once, then cached in obGameMaster.tutorialDone).
function scTutorialProgress()
{
	var _gm = obGameMaster;
	if is_array(_gm.tutorialDone) { return _gm.tutorialDone; }
	_gm.tutorialDone = array_create(9, false);
	if file_exists("tutorial.json")
	{
		var _buf = buffer_load("tutorial.json");
		if _buf != -1
		{
			var _s = undefined;
			try { _s = json_parse(buffer_read(_buf, buffer_string)); } catch (_e) { _s = undefined; }
			buffer_delete(_buf);
			if is_struct(_s) && variable_struct_exists(_s, "done") && is_array(_s.done)
			{
				for (var i = 0; i < min(9, array_length(_s.done)); i++) { _gm.tutorialDone[i] = (_s.done[i] == true); }
			}
		}
	}
	return _gm.tutorialDone;
}

/// Lesson _n is finished: remember it (tutorial.json).
function scTutorialMarkDone(_n)
{
	if _n < 1 || _n > 9 { return; }
	scTutorialProgress(); //(loads the cache)
	var _gm = obGameMaster;
	if _gm.tutorialDone[_n - 1] { return; }
	//Write into the cache itself: with copy on write on, setting an entry of an array
	//this function got back from another would only change a copy
	_gm.tutorialDone[_n - 1] = true;
	var _json = json_stringify({ done: _gm.tutorialDone });
	var _buf = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	buffer_write(_buf, buffer_string, _json);
	buffer_save(_buf, "tutorial.json");
	buffer_delete(_buf);
}

/// True if any lesson is finished (the title's Tutorial button then offers the list).
function scTutorialAnyDone()
{
	var _done = scTutorialProgress();
	for (var i = 0; i < 9; i++) { if _done[i] { return true; } }
	return false;
}

/// Lesson 9 has ended and its own end screen (obTutorial) takes over from "Click to
/// continue" (see scMatchEndStep and scMatchEndDraw).
function scTutorialEndScreen()
{
	return scMatchEnded() && obGameMaster.mission == "T9" && instance_exists(obTutorial) && obTutorial.hintMode;
}

/// Lesson 9's end screen buttons that leave the tutorial (Campaign, vs AI, Local Match,
/// Lessons, Menu): restart the game for a clean slate, and have the title screen go on to
/// _where ("campaign", "vsai", "local", "lessons" or "menu") as it opens (obTutorialButton).
function scTutorialLeave(_where)
{
	var _buf = buffer_create(string_byte_length(_where) + 1, buffer_fixed, 1);
	buffer_write(_buf, buffer_string, _where);
	buffer_save(_buf, "tutorial_next.txt");
	buffer_delete(_buf);
	scRestartGame();
}

/// The title screen has opened: carry out a scTutorialLeave, if there is one waiting.
function scTutorialArrive()
{
	if !file_exists("tutorial_next.txt") { return ""; }
	var _buf = buffer_load("tutorial_next.txt");
	file_delete("tutorial_next.txt");
	if _buf == -1 { return ""; }
	var _where = buffer_read(_buf, buffer_string);
	buffer_delete(_buf);
	switch (_where)
	{
		case "campaign":
			obGameMaster.gameType = "SP";
			scJukeboxTrack(snStartMenu);
			scMenuUi("menu", "menu");
			room_goto(rmStartMenuCampaign);
			break;
		case "vsai":
			scAiStart();
			break;
		case "local":
			obGameMaster.gameType = "MP";
			scJukeboxTrack(snStartMenu);
			scMenuUi("menu", "menu");
			room_goto(rmStartMenu);
			break;
	}
	return _where;
}

// --- helpers for the lesson steps

/// Your first unit called _name, or noone.
function scTutorialUnit(_name)
{
	var _found = noone;
	with (obAbsoluteUnit)
	{
		if _found == noone && pController == obPlayer1 && dying == false && name == _name { _found = id; }
	}
	return _found;
}

/// True if your unit called _name is selected. (Checks the unit's own flag: the
/// player's selectedUnit holds the unit's self, which doesn't compare equal to its id.)
function scTutorialSelected(_name)
{
	var _u = scTutorialUnit(_name);
	return _u != noone && _u.selected == true;
}

/// True if your unit called _name stands still on hex (_c, _r).
function scTutorialUnitAt(_name, _c, _r)
{
	var _u = scTutorialUnit(_name);
	if _u == noone || _u.moving == true { return false; }
	return scHexCol(_u.x) == _c && scHexRow(_u.x, _u.y) == _r;
}

/// The lesson's enemy base (obTutorialBase), or noone.
function scTutorialBase()
{
	return instance_exists(obTutorialBase) ? instance_find(obTutorialBase, 0) : noone;
}

/// The enemy's first unit called _name, or noone.
function scTutorialFoe(_name)
{
	var _found = noone;
	with (obAbsoluteUnit)
	{
		if _found == noone && pController != obPlayer1 && dying == false && name == _name { _found = id; }
	}
	return _found;
}

/// The enemy unit on hex (_c, _r), or noone.
function scTutorialFoeAt(_c, _r)
{
	var _found = noone;
	with (obAbsoluteUnit)
	{
		if _found == noone && pController != obPlayer1 && dying == false && scHexCol(x) == _c && scHexRow(x, y) == _r { _found = id; }
	}
	return _found;
}

/// How many enemy units are left.
function scTutorialFoesLeft()
{
	var _n = 0;
	with (obAbsoluteUnit) { if pController != obPlayer1 && dying == false { _n++; } }
	return _n;
}

/// True if unit _u has been hit (lost some of its own HV) or is gone.
function scTutorialHit(_u)
{
	return _u == noone || !instance_exists(_u) || _u.dying == true || _u.BHV < _u.MHV;
}

/// True if command _c is one of your unit called _name's.
function scTutorialBy(_c, _name)
{
	if !variable_struct_exists(_c, "unit") { return false; }
	var _u = scUnitByUid(_c.unit);
	return _u != noone && _u.name == _name;
}

/// True if command _c is a _type onto / at hex (_col, _row).
function scTutorialAt(_c, _type, _col, _row)
{
	return _c.type == _type && variable_struct_exists(_c, "col") && _c.col == _col && _c.row == _row;
}

/// True if command _c is an attack on the enemy unit on hex (_col, _row).
function scTutorialHits(_c, _col, _row)
{
	if _c.type != "attack" { return false; }
	var _t = scUnitByUid(_c.target);
	return _t != noone && _t == scTutorialFoeAt(_col, _row);
}

/// True if command _c is an attack on the enemy unit called _name.
function scTutorialHitsName(_c, _name)
{
	if _c.type != "attack" { return false; }
	var _t = scUnitByUid(_c.target);
	return _t != noone && _t.name == _name;
}

/// True on your turn once your turn count reaches _n (after an enemy turn).
function scTutorialYourTurn(_n)
{
	return obGameMaster.activePlayer == obPlayer1 && obPlayer1.turnCount >= _n && obGameMaster.alarm[0] <= 0;
}

// --- drawing (obTutorial Draw)

/// A hex outline around (_x, _y), 3 px wide.
function scTutorialHexOutline(_x, _y, _col, _alpha)
{
	draw_set_alpha(_alpha);
	draw_set_color(_col);
	var _r = 44; //the hexes are flat-topped, 96 px corner to corner
	for (var i = 0; i < 6; i++)
	{
		var _a1 = i * 60, _a2 = (i + 1) * 60;
		draw_line_width(_x + lengthdir_x(_r, _a1), _y + lengthdir_y(_r, _a1), _x + lengthdir_x(_r, _a2), _y + lengthdir_y(_r, _a2), 3);
	}
}

/// A bouncing arrow pointing down at (_x, _y).
function scTutorialArrow(_x, _y)
{
	var _b = 5 * sin(current_time / 150);
	draw_set_alpha(1);
	draw_set_color(c_black);
	draw_triangle(_x - 13, _y - 22 + _b, _x + 13, _y - 22 + _b, _x, _y + 2 + _b, false);
	draw_set_color(TUT_GOLD);
	draw_triangle(_x - 10, _y - 20 + _b, _x + 10, _y - 20 + _b, _x, _y - 1 + _b, false);
}

// --- the lessons

/// Lesson 1, First Steps: walk a Pikeman across an empty field and knock down the
/// Clan base (2 HV). Teaches the goal, selecting, moving, End Turn and attacking a
/// base. Hexes A, B and C are (13, 6), (14, 6) and (15, 6); the base is at (16, 6).
function scTutorialLesson1()
{
	return {
		title: "tut1.title",
		marks: [[13, 6, "A"], [14, 6, "B"], [15, 6, "C"]],
		steps: [
			{ text: "tut1.goal", next: true,
				show: function() { return [{ obj: obTutorialBase }]; } },
			{ text: "tut1.select",
				show: function() { return [{ unit: "Pikeman" }]; },
				done: function() { return scTutorialSelected("Pikeman"); } },
			{ text: "tut1.arrows", next: true,
				show: function() { return [{ unit: "Pikeman" }]; } },
			{ text: "tut1.moveA",
				show: function() { return [{ hex: [13, 6] }]; },
				allow: function(_c) { return _c.type == "move" && _c.col == 13 && _c.row == 6; },
				done: function() { return scTutorialUnitAt("Pikeman", 13, 6); } },
			{ text: "tut1.endTurn",
				show: function() { return [{ obj: obButtonL }]; },
				allow: function(_c) { return _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut1.enemyTurn", least: 120,
				done: function() { return obGameMaster.activePlayer == obPlayer1 && obPlayer1.turnCount >= 2; } },
			{ text: "tut1.moveB",
				show: function() { return scTutorialUnitAt("Pikeman", 14, 6) ? [{ obj: obButtonL }] : [{ hex: [14, 6] }]; },
				allow: function(_c)
				{
					if _c.type == "move" { return _c.col == 14 && _c.row == 6; }
					return _c.type == "endTurn" && scTutorialUnitAt("Pikeman", 14, 6);
				},
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut1.enemyTurn", least: 120,
				done: function() { return obGameMaster.activePlayer == obPlayer1 && obPlayer1.turnCount >= 3; } },
			{ text: "tut1.attack",
				show: function() { return scTutorialUnitAt("Pikeman", 15, 6) ? [{ obj: obTutorialBase }] : [{ hex: [15, 6] }]; },
				allow: function(_c)
				{
					if _c.type == "move" { return _c.col == 15 && _c.row == 6; }
					return _c.type == "baseAttack" && scTutorialUnitAt("Pikeman", 15, 6);
				},
				done: function() { var _b = scTutorialBase(); return _b != noone && _b.HV < _b.MHV; } },
			{ text: "tut1.damage", next: true,
				show: function() { return [{ obj: obTutorialBase }]; } },
			{ text: "tut1.again",
				skip: function() { var _b = scTutorialBase(); return _b == noone || _b.HV <= 0; },
				show: function()
				{
					var _u = scTutorialUnit("Pikeman");
					if obGameMaster.activePlayer == obPlayer1 && _u != noone && _u.attacks > 0 { return [{ obj: obTutorialBase }]; }
					return (obGameMaster.activePlayer == obPlayer1) ? [{ obj: obButtonL }] : [];
				},
				allow: function(_c) { return _c.type == "endTurn" || _c.type == "baseAttack"; },
				done: function() { var _b = scTutorialBase(); return _b == noone || _b.HV <= 0; } },
			{ text: "tut1.won", next: true }
		]
	};
}

/// True if one of your commands of type _type (by your unit called _name, if given)
/// went through during the current step.
function scTutorialDid(_type, _name = "")
{
	if !instance_exists(obTutorial) { return false; }
	var _d = obTutorial.did;
	for (var i = 0; i < array_length(_d); i++)
	{
		if _d[i].type == _type && (_name == "" || _d[i].name == _name) { return true; }
	}
	return false;
}

/// True if your unit called _name is a Spirit of the Forest (no own HV left, alive
/// only thanks to the forest it stands on).
function scTutorialSpirit(_name)
{
	var _u = scTutorialUnit(_name);
	return _u != noone && _u.BHV <= 0;
}

/// True if the enemy unit called _name is alive and in view (fog of war).
function scTutorialSeen(_name)
{
	var _seen = false;
	with (obAbsoluteUnit)
	{
		if pController != obPlayer1 && dying == false && name == _name && visible == true { _seen = true; }
	}
	return _seen;
}

/// True if hex (_c, _r) is forest or forest hills.
function scTutorialForest(_c, _r)
{
	var _t = scHexTileAt(_c, _r);
	return _t != noone && (_t.terrain == "forest" || _t.terrain == "forhills");
}

/// What to point at while you deploy a unit: the tier building, then the unit's
/// choice (_selector), then the hex.
function scTutorialDeployShow(_building, _selector, _name, _c, _r)
{
	if obPlayer1.deployingUnit == _name { return [{ hex: [_c, _r] }]; }
	if instance_exists(_selector) { return [{ obj: _selector }]; }
	return [{ obj: _building }];
}

/// Lesson 2, Calling Reinforcements: Energy, deploying, the Deployment Zone and
/// redeploying, spending everything, and a Fast Tier 2 unit. No enemy units.
/// A is the upper exit (10, 5), B (11, 5) just outside it, C (11, 7) outside the
/// lower exit (10, 7). The inner deploy hex (9, 5) is where the first unit goes.
function scTutorialLesson2()
{
	return {
		title: "tut2.title",
		marks: [[10, 5, "A"], [11, 5, "B"], [11, 7, "C"]],
		steps: [
			{ text: "tut2.energy", next: true,
				show: function() { return [{ energy: true }]; } },
			{ text: "tut2.building",
				show: function() { return [{ obj: obPlayer1T1 }]; },
				done: function() { return instance_exists(obP1T1Selector3); } },
			{ text: "tut2.pick",
				show: function() { return instance_exists(obP1T1Selector3) ? [{ obj: obP1T1Selector3 }] : [{ obj: obPlayer1T1 }]; },
				done: function() { return obPlayer1.deployingUnit == "Swordsman"; } },
			{ text: "tut2.deploy",
				show: function() { return scTutorialDeployShow(obPlayer1T1, obP1T1Selector3, "Swordsman", 9, 5); },
				allow: function(_c) { return scTutorialAt(_c, "deploy", 9, 5) && _c.name == "Swordsman"; },
				done: function() { return scTutorialUnitAt("Swordsman", 9, 5); } },
			{ text: "tut2.endTurn",
				show: function() { return [{ obj: obButtonL }]; },
				allow: function(_c) { return _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(2); } },
			{ text: "tut2.redeploy",
				show: function()
				{
					return scTutorialSelected("Swordsman") ? [{ hex: [10, 5] }] : [{ unit: "Swordsman" }];
				},
				allow: function(_c) { return scTutorialAt(_c, "redeploy", 10, 5); },
				done: function() { return scTutorialUnitAt("Swordsman", 10, 5); } },
			{ text: "tut2.out",
				show: function() { return [{ hex: [11, 5] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 11, 5) && scTutorialBy(_c, "Swordsman"); },
				done: function() { return scTutorialUnitAt("Swordsman", 11, 5); } },
			{ text: "tut2.spend",
				show: function()
				{
					if obPlayer1.enAv < 1 { return [{ obj: obButtonL }]; }
					//The two glowing deploy tiles (A and the one behind it) while they're free
					var _l = [], _free = [];
					var _t = [[10, 5], [9, 5]];
					for (var i = 0; i < 2; i++)
					{
						var _tile = scHexTileAt(_t[i][0], _t[i][1]);
						if _tile != noone && _tile.occupied == false { array_push(_free, _t[i]); }
					}
					if array_length(_free) > 0 { array_push(_l, { hexes: _free }); }
					if obPlayer1.deployingUnit == "none" { array_push(_l, { obj: obPlayer1T1 }); }
					return _l;
				},
				allow: function(_c)
				{
					//Any Tier 1 unit, on the two glowing tiles only
					if _c.type == "deploy" { return _c.tier == 1 && _c.col >= 9 && _c.col <= 10 && _c.row == 5; }
					if _c.type == "move" { return !(_c.col == 10 && _c.row == 7); }
					return _c.type == "endTurn" && obPlayer1.enAv < 1;
				},
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(3); } },
			{ text: "tut2.tier2",
				show: function() { return scTutorialDeployShow(obPlayer1T2, obP1T2Selector1, "Cavalier", 10, 7); },
				allow: function(_c) { return scTutorialAt(_c, "deploy", 10, 7) && _c.name == "Cavalier"; },
				done: function() { return scTutorialUnitAt("Cavalier", 10, 7); } },
			{ text: "tut2.fast",
				show: function() { return [{ hex: [11, 7] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 11, 7) && scTutorialBy(_c, "Cavalier"); },
				done: function() { return scTutorialUnitAt("Cavalier", 11, 7); } },
			{ text: "tut2.won", next: true }
		]
	};
}

/// Lesson 3, Steel Meets Steel: damage rolls and strike back. Swordsman (12, 5) and
/// Pikeman (12, 7) against two idle Goblins: A (13, 5) at full health and B (13, 7)
/// with 1 HV. The Swordsman always deals exactly 1, and no strike back can kill it.
function scTutorialLesson3()
{
	return {
		title: "tut3.title",
		marks: [[13, 5, "A"], [13, 7, "B"]],
		steps: [
			{ text: "tut3.numbers", next: true,
				//Selected from the start, so its stats are showing
				enter: function() { with (scTutorialUnit("Swordsman")) { scUnitSelect(); } },
				show: function() { return [{ unit: "Swordsman" }]; } },
			{ text: "tut3.attackA",
				show: function()
				{
					return scTutorialSelected("Swordsman") ? [{ foe: [13, 5] }] : [{ unit: "Swordsman" }];
				},
				allow: function(_c) { return scTutorialBy(_c, "Swordsman") && scTutorialHits(_c, 13, 5); },
				done: function() { return scTutorialDid("attack", "Swordsman") && scTutorialHit(scTutorialUnit("Swordsman")); } },
			{ text: "tut3.struck", next: true,
				show: function() { return [{ unit: "Swordsman" }]; } },
			{ text: "tut3.attackB",
				show: function()
				{
					return scTutorialSelected("Pikeman") ? [{ foe: [13, 7] }] : [{ unit: "Pikeman" }];
				},
				allow: function(_c) { return scTutorialBy(_c, "Pikeman") && scTutorialHits(_c, 13, 7); },
				done: function() { return scTutorialFoeAt(13, 7) == noone; } },
			{ text: "tut3.noStrike", next: true,
				show: function() { return [{ unit: "Pikeman" }]; } },
			{ text: "tut3.endTurn",
				show: function() { return [{ obj: obButtonL }]; },
				allow: function(_c) { return _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(2); } },
			{ text: "tut3.finish",
				skip: function() { return scTutorialFoeAt(13, 5) == noone; },
				show: function() { return [{ foe: [13, 5] }]; },
				allow: function(_c) { return scTutorialHits(_c, 13, 5) || _c.type == "endTurn"; },
				done: function() { return scTutorialFoesLeft() == 0; } },
			{ text: "tut3.won", next: true }
		]
	};
}

/// Lesson 4, Eyes on the Ridge: ranged units. Your Archer starts in the Deployment
/// Zone on the upper exit (10, 5), your Swordsman at (11, 7). An idle Goblin waits at
/// (12, 6); a Centaur at (14, 4) steps to C (13, 5) on the enemy's first turn and
/// shoots the Swordsman on its second. B (11, 5): the Archer's post. D (11, 6): where
/// the Swordsman walks to.
function scTutorialLesson4()
{
	return {
		title: "tut4.title",
		marks: [[11, 5, "B"], [13, 5, "C"], [11, 6, "D"]],
		steps: [
			{ text: "tut4.ranged", next: true,
				show: function() { return [{ ring: "Archer" }, { unit: "Archer" }]; } },
			{ text: "tut4.out",
				show: function() { return [{ foe: "Goblin" }, { hex: [11, 5] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 11, 5) && scTutorialBy(_c, "Archer"); },
				done: function() { return scTutorialUnitAt("Archer", 11, 5); } },
			{ text: "tut4.moveOrShoot",
				show: function() { return [{ obj: obButtonL }]; },
				allow: function(_c) { return _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(2); } },
			{ text: "tut4.shoot",
				show: function() { return [{ ring: "Archer" }, { foe: "Goblin" }]; },
				allow: function(_c) { return scTutorialBy(_c, "Archer") && scTutorialHitsName(_c, "Goblin"); },
				done: function() { return scTutorialDid("attack", "Archer"); } },
			{ text: "tut4.walk",
				show: function() { return scTutorialUnitAt("Swordsman", 11, 6) ? [{ obj: obButtonL }] : [{ hex: [11, 6] }]; },
				allow: function(_c)
				{
					if _c.type == "move" { return scTutorialBy(_c, "Swordsman") && _c.col == 11 && _c.row == 6; }
					return _c.type == "endTurn" && scTutorialUnitAt("Swordsman", 11, 6);
				},
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(3); } },
			{ text: "tut4.shot", next: true,
				show: function() { return [{ unit: "Swordsman" }]; } },
			{ text: "tut4.duel",
				skip: function() { return scTutorialFoe("Centaur") == noone || scTutorialUnit("Archer") == noone; },
				show: function() { return [{ foe: "Centaur" }]; },
				allow: function(_c) { return scTutorialBy(_c, "Archer") && scTutorialHitsName(_c, "Centaur"); },
				//The shot rolls 1 and so does the answer: both live, and both are hurt
				onCmd: function(_c) { if _c.type == "attack" { scRollForce([1, 1]); } },
				done: function()
				{
					var _a = scTutorialUnit("Archer");
					return scTutorialDid("attack", "Archer") && (_a == noone || scTutorialHit(_a) || scTutorialFoe("Centaur") == noone);
				} },
			{ text: "tut4.finish",
				skip: function() { return scTutorialFoesLeft() == 0; },
				allow: function(_c) { return true; },
				done: function() { return scTutorialFoesLeft() == 0; } },
			{ text: "tut4.won", next: true }
		]
	};
}

/// Lesson 5, Lay of the Land: terrain. Hills A (14, 5), Bog B (16, 7), Forest Hills
/// C (13, 8), Mud under both Goblins (15, 5) and (13, 7), Forest under the Swordsman
/// (12, 7), who starts on 1 HV. The lower Goblin hits the Swordsman on the enemy's
/// first turn, which leaves it a Spirit of the Forest.
function scTutorialLesson5()
{
	return {
		title: "tut5.title",
		marks: [[14, 5, "A"], [16, 7, "B"], [13, 8, "C"]],
		steps: [
			{ text: "tut5.terrain", next: true,
				show: function() { return [{ hexes: [[14, 5], [16, 7], [13, 8]] }]; } },
			{ text: "tut5.hills",
				show: function() { return [{ hex: [14, 5] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 14, 5) && scTutorialBy(_c, "Pikeman"); },
				done: function() { return scTutorialUnitAt("Pikeman", 14, 5); } },
			{ text: "tut5.mud",
				show: function() { return [{ foe: [15, 5] }]; },
				allow: function(_c) { return scTutorialBy(_c, "Pikeman") && scTutorialHits(_c, 15, 5); },
				done: function() { return scTutorialDid("attack", "Pikeman"); } },
			{ text: "tut5.bog",
				show: function() { return [{ hex: [16, 7] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 16, 7) && scTutorialBy(_c, "Cavalier"); },
				done: function() { return scTutorialUnitAt("Cavalier", 16, 7); } },
			{ text: "tut5.bogMoves", next: true,
				show: function() { return [{ unit: "Cavalier" }]; } },
			{ text: "tut5.rocks",
				show: function() { return [{ hexes: [[16, 4], [16, 5], [16, 6]] }, { obj: obButtonL }]; },
				allow: function(_c) { return _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(2); } },
			{ text: "tut5.spirit", next: true,
				skip: function() { return !scTutorialSpirit("Swordsman"); },
				show: function() { return [{ unit: "Swordsman" }]; } },
			{ text: "tut5.spiritMove",
				skip: function() { return !scTutorialSpirit("Swordsman"); },
				show: function() { return [{ hex: [13, 8] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 13, 8) && scTutorialBy(_c, "Swordsman"); },
				done: function() { return scTutorialUnitAt("Swordsman", 13, 8); } },
			{ text: "tut5.finish",
				show: function()
				{
					var _l = [];
					with (obAbsoluteUnit) { if pController != obPlayer1 && dying == false { array_push(_l, { foe: [scHexCol(x), scHexRow(x, y)] }); } }
					return _l;
				},
				allow: function(_c)
				{
					//The Spirit fights as normal, but stays on the Forest
					if _c.type == "move" && scTutorialBy(_c, "Swordsman") && scTutorialSpirit("Swordsman")
					{
						return scTutorialForest(_c.col, _c.row); //it can't leave the Forest
					}
					return true;
				},
				done: function() { return scTutorialFoesLeft() == 0; } },
			{ text: "tut5.won", next: true }
		]
	};
}

/// Lesson 6, Know Your Troops: Healer, Fast, Flying and Armored, one action each.
/// Monk (12, 6), Paladin (13, 6) on 4 of 7 HV, Griffin (14, 8), Cavalier (12, 4).
/// Idle Goblin (14, 5) and Centaur (16, 8) behind the rocks; the Goblin at (14, 6) hits
/// the Paladin on the enemy's first turn with a 2 that its armour always blocks.
/// A (13, 5): where the Cavalier attacks from. B (15, 8): a rock the Griffin lands on.
function scTutorialLesson6()
{
	return {
		title: "tut6.title",
		marks: [[13, 5, "A"], [15, 8, "B"]],
		steps: [
			{ text: "tut6.traits", next: true,
				//Selected from the start, so its traits and stats are showing
				enter: function() { with (scTutorialUnit("Paladin")) { scUnitSelect(); } },
				show: function() { return [{ unit: "Paladin" }]; } },
			{ text: "tut6.heal",
				show: function()
				{
					return scTutorialSelected("Monk") ? [{ unit: "Paladin" }] : [{ unit: "Monk" }];
				},
				allow: function(_c) { return _c.type == "heal" && scTutorialBy(_c, "Monk"); },
				done: function() { return scTutorialDid("heal", "Monk"); } },
			{ text: "tut6.fast",
				show: function() { return scTutorialUnitAt("Cavalier", 13, 5) ? [{ foe: [14, 5] }] : [{ hex: [13, 5] }]; },
				allow: function(_c)
				{
					if !scTutorialBy(_c, "Cavalier") { return false; }
					return scTutorialAt(_c, "move", 13, 5) || (scTutorialHits(_c, 14, 5) && scTutorialUnitAt("Cavalier", 13, 5));
				},
				//(waits for the hit to land: the Goblin dies a moment after the attack starts)
				done: function() { return scTutorialDid("attack", "Cavalier") && scTutorialFoeAt(14, 5) == noone; } },
			{ text: "tut6.fastAgain",
				skip: function() { return !scTutorialUnitAt("Cavalier", 13, 5); },
				show: function() { return [{ hex: [14, 5] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 14, 5) && scTutorialBy(_c, "Cavalier"); },
				done: function() { return scTutorialUnitAt("Cavalier", 14, 5); } },
			{ text: "tut6.fly",
				show: function() { return [{ hex: [15, 8] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 15, 8) && scTutorialBy(_c, "Griffin"); },
				done: function() { return scTutorialUnitAt("Griffin", 15, 8); } },
			{ text: "tut6.strike",
				show: function() { return [{ foe: "Centaur" }]; },
				allow: function(_c) { return scTutorialBy(_c, "Griffin") && scTutorialHitsName(_c, "Centaur"); },
				done: function() { return scTutorialDid("attack", "Griffin"); } },
			{ text: "tut6.armor",
				show: function() { return [{ obj: obButtonL }, { unit: "Paladin" }]; },
				allow: function(_c) { return _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(2); } },
			{ text: "tut6.clang", next: true,
				show: function() { return [{ unit: "Paladin" }]; } },
			{ text: "tut6.finish",
				skip: function() { return scTutorialFoesLeft() == 0; },
				allow: function(_c) { return true; },
				done: function() { return scTutorialFoesLeft() == 0; } },
			{ text: "tut6.won", next: true }
		]
	};
}

/// Lesson 7, Into the Fog: vision. Fog is on. Archer (12, 6), Pikemen (12, 5) and
/// (12, 7), Cavalier (11, 6). Two Goblins lie in ambush in the forest at (15, 5) and
/// (15, 6); a Centaur guards (16, 6) behind them. A (13, 6): the Archer's lookout.
function scTutorialLesson7()
{
	return {
		title: "tut7.title",
		marks: [[13, 6, "A"]],
		steps: [
			{ text: "tut7.fog", next: true,
				show: function() { return [{ vision: true }]; } },
			{ text: "tut7.look",
				show: function() { return [{ hex: [13, 6] }]; },
				allow: function(_c) { return scTutorialAt(_c, "move", 13, 6) && scTutorialBy(_c, "Archer"); },
				done: function() { return scTutorialUnitAt("Archer", 13, 6) && scTutorialSeen("Goblin"); } },
			{ text: "tut7.found", next: true,
				show: function() { return [{ foe: [15, 5] }, { foe: [15, 6] }]; } },
			{ text: "tut7.close",
				show: function() { return [{ obj: obButtonL }]; },
				allow: function(_c) { return (_c.type == "move" && scTutorialBy(_c, "Pikeman")) || _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut.enemyTurn", least: 120,
				done: function() { return scTutorialYourTurn(2); } },
			{ text: "tut7.scout",
				skip: function() { return scTutorialFoe("Centaur") == noone || scTutorialSeen("Centaur"); },
				show: function() { return [{ unit: "Cavalier" }]; },
				allow: function(_c) { return true; },
				done: function() { return scTutorialFoe("Centaur") == noone || scTutorialSeen("Centaur"); } },
			{ text: "tut7.win",
				skip: function() { return scTutorialFoesLeft() == 0; },
				allow: function(_c) { return true; },
				done: function() { return scTutorialFoesLeft() == 0; } },
			{ text: "tut7.won", next: true }
		]
	};
}

/// Lesson 8, Command and Upgrade: your 13th turn with 10 Energy. Buy the Pikeman
/// upgrade, deploy one at A (10, 5) and let it cut down the idle Goblin at (11, 5),
/// then name the Paladin (12, 6) Commander and bring down the Ogre (15, 6), guarded by
/// a Goblin (15, 7). Your Archer is at (13, 7). Losing the Paladin fails the lesson.
function scTutorialLesson8()
{
	return {
		title: "tut8.title",
		marks: [[10, 5, "A"]],
		steps: [
			{ text: "tut8.upgrades", next: true,
				show: function() { return [{ obj: obPlayer1T1 }]; } },
			{ text: "tut8.buy",
				show: function() { return instance_exists(obP1T1Upgrade1) ? [{ obj: obP1T1Upgrade1 }] : [{ obj: obPlayer1T1 }]; },
				allow: function(_c) { return _c.type == "upgrade" && _c.flag == "T1AUp"; },
				done: function() { return obPlayer1.T1AUp == true; } },
			{ text: "tut8.deploy",
				show: function() { return scTutorialDeployShow(obPlayer1T1, obP1T1Selector1, "Pikeman", 10, 5); },
				allow: function(_c) { return scTutorialAt(_c, "deploy", 10, 5) && _c.name == "Pikeman"; },
				done: function() { return scTutorialUnitAt("Pikeman", 10, 5); } },
			{ text: "tut8.double",
				skip: function() { return scTutorialFoeAt(11, 5) == noone; },
				show: function() { return [{ foe: [11, 5] }]; },
				allow: function(_c) { return scTutorialBy(_c, "Pikeman") && scTutorialHits(_c, 11, 5); },
				done: function() { return scTutorialFoeAt(11, 5) == noone; } },
			{ text: "tut8.commander",
				show: function()
				{
					return scTutorialSelected("Paladin") ? [{ obj: obPlayer1Base }] : [{ unit: "Paladin" }];
				},
				allow: function(_c) { return _c.type == "commander" && scTutorialBy(_c, "Paladin"); },
				done: function() { var _u = scTutorialUnit("Paladin"); return _u != noone && _u.commander == true; } },
			{ text: "tut8.buffs", next: true,
				show: function() { return [{ unit: "Paladin" }]; } },
			{ text: "tut8.ogre",
				show: function() { return [{ foe: "Ogre" }]; },
				allow: function(_c) { return true; },
				done: function() { return scTutorialFoe("Ogre") == noone; },
				fail: function() { return scTutorialUnit("Paladin") == noone; },
				failText: "tut8.fail" },
			{ text: "tut8.won", next: true }
		]
	};
}

/// Lesson 9, Trial by Fire: a real vs AI match on The Outback against the Easy bot.
/// No steps: the coach only speaks up when a hint's when() first comes true (each hint
/// once), in a box in the middle of the screen with an OK button.
function scTutorialLesson9()
{
	return {
		title: "tut9.title",
		steps: [],
		hints: [
			{ text: "tut9.start",
				when: function() { return obGameMaster.turnNumber >= 1 && obGameMaster.activePlayer == obPlayer1; } },
			{ text: "tut9.energy",
				when: function() { return obTutorial.wasted && scTutorialYourTurn(2) && obPlayer1.turnCount <= 4; } }, //(from turn 5 saving up is a real play)
			{ text: "tut9.attack",
				when: function() { return scTutorialYourTurn(6) && !obTutorial.attacked; } },
			{ text: "tut9.base",
				when: function()
				{
					var _b = instance_exists(obPlayer1Base) ? instance_find(obPlayer1Base, 0) : noone;
					if _b == noone || obGameMaster.activePlayer != obPlayer1 { return false; }
					var _near = false;
					with (obAbsoluteUnit)
					{
						if pController == obPlayer2 && dying == false && tile != "D" && scHexDistance(id, _b) <= 2 { _near = true; }
					}
					return _near;
				} },
			{ text: "tut9.upgrades",
				when: function() { return scTutorialYourTurn(8); } },
			{ text: "tut9.commander",
				when: function() { return scTutorialYourTurn(13); } },
			{ text: "tut9.spirit",
				when: function()
				{
					var _s = false;
					with (obAbsoluteUnit) { if pController == obPlayer1 && dying == false && BHV <= 0 && HV == 1 { _s = true; } }
					return _s;
				} }
		]
	};
}
