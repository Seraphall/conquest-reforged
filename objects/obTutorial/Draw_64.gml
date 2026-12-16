/// @desc The coach panel: lesson title, what to do, Next, Restart lesson, Skip lesson
/// (lesson 9: the hint box with OK, and its end screen)
//Lesson 9 is over: under the result banner, a line and three buttons
if scTutorialEndScreen()
{
	var _e = obGameMaster.matchEnd;
	if _e.t < _e.delay + MATCH_END_FADE + MATCH_END_CLICK { exit; }
	var _won = (_e.winner == "P1");
	var _gw = display_get_gui_width(), _gh = display_get_gui_height();
	draw_set_font(fnMenu);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	scDrawText(_gw / 2, _gh / 2 + 110, scText(_won ? "tut9.ready" : "tut9.again"));
	var _labels = _won ? ["tut9.campaign", "tut9.vsai", "tut9.local"] : ["tut9.retry", "tut9.lessons", "tut9.menu"];
	for (var i = 0; i < 3; i++)
	{
		var _r = endButtons[i];
		var _bx = (_r[0] + _r[2]) / 2, _by = (_r[1] + _r[3]) / 2;
		draw_sprite_ext(spVS, 0, _bx, _by, (_r[2] - _r[0]) / sprite_get_width(spVS), (_r[3] - _r[1]) / sprite_get_height(spVS), 0, c_white, 1);
		scDrawText(_bx, _by - 4, scText(_labels[i]));
	}
	draw_set_valign(fa_top);
	exit;
}
if scMatchEnded() { exit; }
if hintMode && hint == -1 { exit; }
if !hintMode && step >= array_length(lesson.steps) { exit; }
//The panel is laid out in room coordinates; turn them into GUI ones through the view
var _vx = 0, _vy = 0, _vw = room_width;
if view_enabled
{
	var _cam = view_camera[0];
	_vx = camera_get_view_x(_cam);
	_vy = camera_get_view_y(_cam);
	_vw = camera_get_view_width(_cam);
}
var _k = display_get_gui_width() / _vw;
var _x1 = (panel[0] - _vx) * _k, _y1 = (panel[1] - _vy) * _k;
var _x2 = (panel[2] - _vx) * _k, _y2 = (panel[3] - _vy) * _k;
var _cx = (_x1 + _x2) / 2;
var _text = "";
if hintMode { _text = lesson.hints[hint].text; }
else if failed { _text = lesson.steps[step].failText; }
else { _text = lesson.steps[step].text; }

draw_set_alpha(0.8);
draw_set_color(c_black);
draw_rectangle(_x1, _y1, _x2, _y2, false);
draw_set_alpha(1);
draw_set_color(TUT_ORANGE);
draw_rectangle(_x1, _y1, _x2, _y2, true);
draw_rectangle(_x1 + 1, _y1 + 1, _x2 - 1, _y2 - 1, true);

//The coach's own font (fnCoach, a larger copy of fnMenu), drawn with smoothing so thin
//strokes (the bar of a t) don't drop out when it's scaled down. _f: text scale that
//gives the same size whatever fnCoach's bitmap size is (fnMenu's lines are 68 high).
draw_set_font(fnCoach);
var _f = _k * 68 / max(1, string_height("M"));
var _texFilter = gpu_get_texfilter(); //(put back afterwards: some platforms smooth everything)
gpu_set_texfilter(true);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
var _ts = 0.55 * _f;
scDrawTextTransformed(_cx, _y1 + 10 * _k, scText(lesson.title), _ts, _ts, 0);
draw_set_color(c_white);
_ts = 0.48 * _f;
scDrawTextExtTransformed(_cx, _y1 + 50 * _k, scText(_text), -1, ((_x2 - _x1) - 24 * _k) / _ts, _ts, _ts, 0);

draw_set_valign(fa_middle);
//Lesson 9: just OK
if hintMode
{
	var _by = ((btnOk[1] + btnOk[3]) / 2 - _vy) * _k;
	var _bx = ((btnOk[0] + btnOk[2]) / 2 - _vx) * _k;
	var _bs = (btnOk[2] - btnOk[0]) * _k / sprite_get_width(spVS);
	draw_sprite_ext(spVS, 0, _bx, _by, _bs, _bs, 0, c_white, 1);
	scDrawTextTransformed(_bx, _by - 2 * _k, scText("tut.ok"), 0.5 * _f, 0.5 * _f, 0);
	draw_set_valign(fa_top);
	gpu_set_texfilter(_texFilter);
	exit;
}
var _s = lesson.steps[step];
//Next (Finish on the last step), only on steps that wait for it
if !failed && variable_struct_exists(_s, "next") && _s.next == true && hold == 0
{
	var _by = ((btnNext[1] + btnNext[3]) / 2 - _vy) * _k;
	var _bs = (btnNext[2] - btnNext[0]) * _k / sprite_get_width(spVS);
	draw_sprite_ext(spVS, 0, _cx, _by, _bs, _bs, 0, c_white, 1);
	var _last = (step == array_length(lesson.steps) - 1);
	scDrawTextTransformed(_cx, _by - 2 * _k, scText(_last ? "tut.finish" : "tut.next"), 0.5 * _f, 0.5 * _f, 0);
}
//Restart / Skip / Exit
draw_set_color(c_ltgray);
var _small = [[btnRestart, "tut.restart"], [btnSkip, "tut.skip"], [btnExit, "tut.exit"]];
for (var i = 0; i < 3; i++)
{
	var _r = _small[i][0];
	var _rx1 = (_r[0] - _vx) * _k, _ry1 = (_r[1] - _vy) * _k, _rx2 = (_r[2] - _vx) * _k, _ry2 = (_r[3] - _vy) * _k;
	draw_rectangle(_rx1, _ry1, _rx2, _ry2, true);
	scDrawTextTransformed((_rx1 + _rx2) / 2, (_ry1 + _ry2) / 2 - 2 * _k, scText(_small[i][1]), 0.36 * _f, 0.36 * _f, 0);
}
draw_set_color(c_white);
draw_set_valign(fa_top);
gpu_set_texfilter(_texFilter);
