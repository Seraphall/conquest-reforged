/// Text drawing with smoothing for the Gabriola fonts (fnMenu, fnGame, fnGuide, fnCoach).
/// Same effect as the tutorial coach panel: texture filtering is switched on just for the
/// text, so thin strokes stay visible and edges look soft when the game is scaled.
/// Other fonts (Cambria audio buttons, the pixel font) and every sprite stay crisp.
/// Use these in place of draw_text / draw_text_transformed / draw_text_ext_transformed.

/// true when the current font is one of the Gabriola fonts
function scDrawTextSmooth()
{
	var _f = draw_get_font();
	return _f == fnMenu || _f == fnGame || _f == fnGuide || _f == fnCoach;
}

function scDrawText(_x, _y, _str)
{
	if !scDrawTextSmooth() { draw_text(_x, _y, _str); return; }
	var _filter = gpu_get_texfilter();
	gpu_set_texfilter(true);
	draw_text(_x, _y, _str);
	gpu_set_texfilter(_filter);
}

function scDrawTextTransformed(_x, _y, _str, _xs, _ys, _angle)
{
	if !scDrawTextSmooth() { draw_text_transformed(_x, _y, _str, _xs, _ys, _angle); return; }
	var _filter = gpu_get_texfilter();
	gpu_set_texfilter(true);
	draw_text_transformed(_x, _y, _str, _xs, _ys, _angle);
	gpu_set_texfilter(_filter);
}

function scDrawTextExtTransformed(_x, _y, _str, _sep, _w, _xs, _ys, _angle)
{
	if !scDrawTextSmooth() { draw_text_ext_transformed(_x, _y, _str, _sep, _w, _xs, _ys, _angle); return; }
	var _filter = gpu_get_texfilter();
	gpu_set_texfilter(true);
	draw_text_ext_transformed(_x, _y, _str, _sep, _w, _xs, _ys, _angle);
	gpu_set_texfilter(_filter);
}
