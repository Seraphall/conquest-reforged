/// @desc The coach for a tutorial lesson (see scTutorial)
lessonNo = obGameMaster.tutorialLesson;
lesson = scTutorialLesson(lessonNo);
if is_undefined(lesson) { instance_destroy(); exit; }
step = 0;
hold = 0; //frames left before the next step shows (after one comes true)
entered = false; //the current step's enter() has run
shown = 0; //frames the current step has been up (see the step key least)
failed = false; //the step's fail() came true: only Restart lesson / Skip lesson are left
did = []; //your commands during the current step: { type, name } (see scTutorialDid)

//Lesson 9: hints instead of steps (see scTutorialLesson9)
hintMode = variable_struct_exists(lesson, "hints");
hint = -1; //the hint on screen, or -1
hintSeen = [];
if hintMode { hintSeen = array_create(array_length(lesson.hints), false); }
wasted = false; //you ended one of your first 4 turns with Energy left
attacked = false; //you have attacked something

//The coach panel, in room coordinates (the level's coach: [x1, y1, x2, y2], else the
//empty right-hand side of the board), and its buttons
var _l = scCampaignLevel();
panel = (is_struct(_l) && variable_struct_exists(_l, "coach")) ? _l.coach : [1225, 440, 1458, 830];
var _cx = (panel[0] + panel[2]) / 2;
btnNext = [_cx - 55, panel[3] - 106, _cx + 55, panel[3] - 70];
//Restart / Skip / Exit: three buttons side by side along the bottom
var _bw = (panel[2] - panel[0] - 18) / 3;
btnRestart = [panel[0] + 6, panel[3] - 50, panel[0] + 6 + _bw, panel[3] - 12];
btnSkip = [btnRestart[2] + 3, panel[3] - 50, btnRestart[2] + 3 + _bw, panel[3] - 12];
btnExit = [btnSkip[2] + 3, panel[3] - 50, panel[2] - 6, panel[3] - 12];
//Lesson 9's hint box: the middle of the board, with OK; no panel while no hint shows
hintBox = [720, 450, 1170, 640];
_cx = (hintBox[0] + hintBox[2]) / 2;
btnOk = [_cx - 55, hintBox[3] - 46, _cx + 55, hintBox[3] - 10];
if hintMode { panel = [-1, -1, -1, -1]; }

/// May the player do this command now? (scTutorialAllows)
allows = function(_cmd)
{
	if hintMode { return true; }
	if failed || hold > 0 || step >= array_length(lesson.steps) { return false; }
	var _s = lesson.steps[step];
	if !variable_struct_exists(_s, "allow") { return false; }
	return _s.allow(_cmd);
};

/// One of your commands is about to be carried out (scTutorialOnCommand)
onCommand = function(_cmd)
{
	var _u = variable_struct_exists(_cmd, "unit") ? scUnitByUid(_cmd.unit) : noone;
	array_push(did, { type: _cmd.type, name: (_u != noone) ? _u.name : "" });
	if _cmd.type == "attack" || _cmd.type == "baseAttack" { attacked = true; }
	if _cmd.type == "endTurn" && obPlayer1.enAv > 0 && obPlayer1.turnCount <= 4 { wasted = true; }
	if hintMode || step >= array_length(lesson.steps) { return; }
	var _s = lesson.steps[step];
	if variable_struct_exists(_s, "onCmd") { _s.onCmd(_cmd); }
};

/// On to the next step that isn't skipped; past the last one, the lesson is won.
advance = function()
{
	step++;
	did = [];
	shown = 0;
	entered = false;
	while (step < array_length(lesson.steps))
	{
		var _s = lesson.steps[step];
		if variable_struct_exists(_s, "skip") && _s.skip() { step++; }
		else { break; }
	}
	if step >= array_length(lesson.steps)
	{
		//The victory banner, then the next lesson (none left: the title screen)
		scTutorialMarkDone(lessonNo);
		scMatchEnd("P1", "objective", "tutorial" + string(lessonNo + 1), 20);
	}
};

//Lesson 9's end screen (GUI coordinates, see Draw GUI): three buttons under the banner
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
endButtons = [];
for (var i = 0; i < 3; i++)
{
	var _bx = _gw / 2 + (i - 1) * 260;
	array_push(endButtons, [_bx - 115, _gh / 2 + 190, _bx + 115, _gh / 2 + 250]);
}
endMarked = false; //lesson 9's win has been saved

/// True if the mouse is in a [x1, y1, x2, y2] room rectangle
inRect = function(_r)
{
	return point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]);
};
