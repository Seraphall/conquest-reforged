/// @desc Run the lesson's steps (or lesson 9's hints) and the panel's buttons
if scMatchEnded() { exit; }

//Lesson 9: show a hint the first time it applies; OK puts it away
if hintMode
{
	if hint == -1
	{
		for (var i = 0; i < array_length(lesson.hints); i++)
		{
			if !hintSeen[i] && lesson.hints[i].when()
			{
				hint = i;
				hintSeen[i] = true;
				panel = hintBox;
				sfx(snSelect);
				break;
			}
		}
	}
	else if mouse_check_button_pressed(mb_left) && inRect(btnOk)
	{
		sfx(snButtonClick);
		hint = -1;
		panel = [-1, -1, -1, -1];
	}
	exit;
}

if step >= array_length(lesson.steps) { exit; }
var _s = lesson.steps[step];

//A step came true: a short pause so its move or hit plays out, then the next one
if hold > 0
{
	hold--;
	if hold == 0 { advance(); }
	exit;
}
if !failed && variable_struct_exists(_s, "fail") && _s.fail() { failed = true; sfx(snError, 0); }
//The step's enter(), once your turn is under way
if !entered && obGameMaster.turnNumber >= 1 && obGameMaster.activePlayer == obPlayer1 && obGameMaster.alarm[0] <= 0
{
	entered = true;
	if variable_struct_exists(_s, "enter") { _s.enter(); }
}
shown++;
var _least = variable_struct_exists(_s, "least") ? _s.least : 0;
if !failed && shown >= _least && variable_struct_exists(_s, "done") && _s.done() { hold = TUT_HOLD; exit; }

if mouse_check_button_pressed(mb_left) && obGameMaster.confirmAction == "none"
{
	if !failed && variable_struct_exists(_s, "next") && _s.next == true && inRect(btnNext)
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
	else if inRect(btnExit)
	{
		sfx(snButtonClick);
		scRestartGame(); //back to the title screen
	}
}
