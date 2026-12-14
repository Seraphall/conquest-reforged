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
/// The panel always has Restart lesson and Skip lesson. The last step's button is
/// Finish, which ends the lesson with the victory banner and goes on to the next one
/// (after the last lesson: back to the title screen).
/// No hover anywhere: everything works with left clicks only (room for a mobile port).

#macro TUT_HOLD 30 //frames between a step coming true and the next one showing
#macro TUT_GOLD #FFD24A //what the coach points at
#macro TUT_ORANGE #E86A17 //the coach panel (the Attacker's colour)

/// True in a tutorial lesson room.
function scTutorialRoom()
{
	return room == rmTutorial1;
}

/// The room of lesson _n, or -1 if there is no such lesson.
function scTutorialRoomOf(_n)
{
	switch (_n)
	{
		case 1: return rmTutorial1;
	}
	return -1;
}

/// The steps of lesson _n (see the top of this script), or undefined.
function scTutorialLesson(_n)
{
	switch (_n)
	{
		case 1: return scTutorialLesson1();
	}
	return undefined;
}

/// Start lesson _n from anywhere: the title screen button, Restart lesson, Skip
/// lesson, or the end of the lesson before. No lesson _n: back to the title screen.
function scTutorialStart(_n)
{
	var _rm = scTutorialRoomOf(_n);
	if _rm == -1 { scRestartGame(); return; }
	scLevelCleanUp();
	with (obPlayer1) { scTutorialResetPlayer(); faction = "Empire"; }
	with (obPlayer2) { scTutorialResetPlayer(); faction = "Clan"; }
	var _gm = obGameMaster;
	_gm.gameType = "SP";
	_gm.mission = "T" + string(_n);
	_gm.tutorialLesson = _n;
	_gm.tileTheme = "dirt";
	_gm.activePlayer = obPlayer1;
	_gm.turnNumber = 0;
	_gm.campTurn = 0;
	_gm.aiTurn = -1;
	_gm.aiFresh = false;
	_gm.aiWait = 0;
	_gm.t1Up = false;
	_gm.t2Up = false;
	_gm.t3Up = false;
	_gm.deployment = false;
	_gm.confirmAction = "none";
	_gm.alarm[0] = 1; //turn 1 starts in the lesson room
	scSetCursor("Empire");
	scMenuUi("game", "game");
	room_goto(_rm);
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

/// obGameMaster Room Start: in a lesson room, switch the fog as the lesson says and
/// start the coach.
function scTutorialRoomStart()
{
	obGameMaster.fogOff = false;
	if !scCampaignActive() { return; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "tutorial") { return; }
	if variable_struct_exists(_l, "fog") && _l.fog == false { obGameMaster.fogOff = true; }
	obGameMaster.tutorialLesson = _l.tutorial;
	if !instance_exists(obTutorial) { instance_create_depth(0, 0, -12000, obTutorial); }
}

/// scCommandValid: may the player do this right now? (Always yes outside a lesson,
/// and for the enemy side.)
function scTutorialAllows(_cmd)
{
	if !instance_exists(obTutorial) || _cmd.seat != 0 { return true; }
	return obTutorial.allows(_cmd);
}

/// scInputLocked: the mouse is over the coach panel, so the board under it ignores
/// the click.
function scTutorialPanelHit()
{
	if !instance_exists(obTutorial) { return false; }
	var _r = obTutorial.panel;
	return point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]);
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
				done: function() { var _u = scTutorialUnit("Pikeman"); return _u != noone && obPlayer1.selectedUnit == _u; } },
			{ text: "tut1.moveA",
				show: function() { return [{ hex: [13, 6] }]; },
				allow: function(_c) { return _c.type == "move" && _c.col == 13 && _c.row == 6; },
				done: function() { return scTutorialUnitAt("Pikeman", 13, 6); } },
			{ text: "tut1.endTurn",
				show: function() { return [{ obj: obButtonL }]; },
				allow: function(_c) { return _c.type == "endTurn"; },
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut1.enemyTurn",
				done: function() { return obGameMaster.activePlayer == obPlayer1 && obPlayer1.turnCount >= 2; } },
			{ text: "tut1.moveB",
				show: function() { return scTutorialUnitAt("Pikeman", 14, 6) ? [{ obj: obButtonL }] : [{ hex: [14, 6] }]; },
				allow: function(_c)
				{
					if _c.type == "move" { return _c.col == 14 && _c.row == 6; }
					return _c.type == "endTurn" && scTutorialUnitAt("Pikeman", 14, 6);
				},
				done: function() { return obGameMaster.activePlayer == obPlayer2; } },
			{ text: "tut1.enemyTurn",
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
