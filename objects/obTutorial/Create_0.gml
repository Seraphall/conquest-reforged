/// @desc The coach for a tutorial lesson (see scTutorial)
lessonNo = obGameMaster.tutorialLesson;
lesson = scTutorialLesson(lessonNo);
if is_undefined(lesson) { instance_destroy(); exit; }
step = 0;
hold = 0; //frames left before the next step shows (after one comes true)

//The coach panel, in room coordinates (the level's coach: [x1, y1, x2, y2], else the
//empty right-hand side of the board), and its buttons
var _l = scCampaignLevel();
panel = (is_struct(_l) && variable_struct_exists(_l, "coach")) ? _l.coach : [1225, 440, 1458, 830];
var _cx = (panel[0] + panel[2]) / 2;
btnNext = [_cx - 55, panel[3] - 106, _cx + 55, panel[3] - 70];
btnRestart = [panel[0] + 6, panel[3] - 50, _cx - 3, panel[3] - 12];
btnSkip = [_cx + 3, panel[3] - 50, panel[2] - 6, panel[3] - 12];

/// May the player do this command now? (scTutorialAllows)
allows = function(_cmd)
{
	if hold > 0 || step >= array_length(lesson.steps) { return false; }
	var _s = lesson.steps[step];
	if !variable_struct_exists(_s, "allow") { return false; }
	return _s.allow(_cmd);
};

/// On to the next step that isn't skipped; past the last one, the lesson is won.
advance = function()
{
	step++;
	while (step < array_length(lesson.steps))
	{
		var _s = lesson.steps[step];
		if variable_struct_exists(_s, "skip") && _s.skip() { step++; }
		else { break; }
	}
	if step >= array_length(lesson.steps)
	{
		//The victory banner, then the next lesson (none left: the title screen)
		scMatchEnd("P1", "objective", "tutorial" + string(lessonNo + 1), 20);
	}
};

/// True if the mouse is in a [x1, y1, x2, y2] room rectangle
inRect = function(_r)
{
	return point_in_rectangle(mouse_x, mouse_y, _r[0], _r[1], _r[2], _r[3]);
};
