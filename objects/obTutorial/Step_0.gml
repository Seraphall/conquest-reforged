/// @desc Run the lesson's steps and the panel's buttons
if scMatchEnded() { exit; }
if step >= array_length(lesson.steps) { exit; }
var _s = lesson.steps[step];

//A step came true: a short pause so its move or hit plays out, then the next one
if hold > 0
{
	hold--;
	if hold == 0 { advance(); }
	exit;
}
if variable_struct_exists(_s, "done") && _s.done() { hold = TUT_HOLD; exit; }

if mouse_check_button_pressed(mb_left) && obGameMaster.confirmAction == "none"
{
	if variable_struct_exists(_s, "next") && _s.next == true && inRect(btnNext)
	{
		sfx(snSelect);
		advance();
	}
	else if inRect(btnRestart)
	{
		sfx(snButtonClick);
		scTutorialStart(lessonNo);
	}
	else if inRect(btnSkip)
	{
		sfx(snButtonClick);
		scTutorialStart(lessonNo + 1);
	}
}
