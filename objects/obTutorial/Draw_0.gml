/// @desc The lesson's marked hexes, and what the current step points at
if hintMode || failed || scMatchEnded() || step >= array_length(lesson.steps) { exit; }
draw_set_font(fnMenu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

//Marked hexes (A, B, C...): a faint outline, and the letter while nobody stands there
var _marks = variable_struct_exists(lesson, "marks") ? lesson.marks : [];
for (var i = 0; i < array_length(_marks); i++)
{
	var _m = _marks[i];
	var _x = scHexX(_m[0]), _y = scHexY(_m[0], _m[1]);
	scTutorialHexOutline(_x, _y, c_white, 0.45);
	if !position_meeting(_x, _y, obAbsoluteUnit)
	{
		draw_set_alpha(0.9);
		draw_set_color(c_white);
		scDrawTextTransformed(_x, _y, _m[2], 0.9, 0.9, 0);
	}
}

//What the step points at: a pulsing outline and a bouncing arrow
var _s = lesson.steps[step];
if hold == 0 && variable_struct_exists(_s, "show")
{
	var _list = _s.show();
	var _a = 0.55 + 0.45 * sin(current_time / 180);
	for (var i = 0; i < array_length(_list); i++)
	{
		var _h = _list[i];
		if variable_struct_exists(_h, "hex")
		{
			var _x = scHexX(_h.hex[0]), _y = scHexY(_h.hex[0], _h.hex[1]);
			scTutorialHexOutline(_x, _y, TUT_GOLD, _a);
			scTutorialArrow(_x, _y - 46);
		}
		else if variable_struct_exists(_h, "hexes")
		{
			for (var k = 0; k < array_length(_h.hexes); k++)
			{
				var _x = scHexX(_h.hexes[k][0]), _y = scHexY(_h.hexes[k][0], _h.hexes[k][1]);
				scTutorialHexOutline(_x, _y, TUT_GOLD, _a);
				scTutorialArrow(_x, _y - 46);
			}
		}
		else if variable_struct_exists(_h, "unit")
		{
			var _u = scTutorialUnit(_h.unit);
			if _u != noone
			{
				scTutorialHexOutline(_u.x, _u.y, TUT_GOLD, _a);
				scTutorialArrow(_u.x, _u.y - 46);
			}
		}
		else if variable_struct_exists(_h, "foe")
		{
			var _u = is_string(_h.foe) ? scTutorialFoe(_h.foe) : scTutorialFoeAt(_h.foe[0], _h.foe[1]);
			if _u != noone && _u.visible
			{
				scTutorialHexOutline(_u.x, _u.y, TUT_GOLD, _a);
				scTutorialArrow(_u.x, _u.y - 46);
			}
		}
		else if variable_struct_exists(_h, "ring")
		{
			//The hexes a ranged unit can shoot: exactly 2 away
			var _u = scTutorialUnit(_h.ring);
			if _u != noone
			{
				with (obTile) { if scHexDistance(id, _u) == scUnitRange(_u) { scTutorialHexOutline(x, y, TUT_GOLD, _a * 0.8); } }
			}
		}
		else if variable_struct_exists(_h, "vision")
		{
			//Every hex one of your units can see (vision = range: 1, or 2 for ranged)
			with (obTile)
			{
				var _t = id, _sees = false;
				with (obAbsoluteUnit)
				{
					if !_sees && pController == obPlayer1 && dying == false && scHexDistance(id, _t) <= scUnitRange(id) { _sees = true; }
				}
				if _sees { scTutorialHexOutline(x, y, TUT_GOLD, _a * 0.8); }
			}
		}
		else if variable_struct_exists(_h, "energy") && instance_exists(obPlayer1Base)
		{
			//Your Energy pips: a row above your base, growing left (see scBaseDraw)
			var _b = instance_find(obPlayer1Base, 0);
			draw_set_alpha(_a);
			draw_set_color(TUT_GOLD);
			for (var k = 0; k <= 2; k++) { draw_rectangle(_b.x - 200 - k, _b.y - 195 - k, _b.x + 52 + k, _b.y - 165 + k, true); }
			scTutorialArrow(_b.x + 38, _b.y - 197);
		}
		else if variable_struct_exists(_h, "obj") && instance_exists(_h.obj)
		{
			var _i = instance_find(_h.obj, 0);
			draw_set_alpha(_a);
			draw_set_color(TUT_GOLD);
			for (var k = 3; k <= 5; k++) { draw_rectangle(_i.bbox_left - k, _i.bbox_top - k, _i.bbox_right + k, _i.bbox_bottom + k, true); }
			scTutorialArrow((_i.bbox_left + _i.bbox_right) / 2, _i.bbox_top - 8);
		}
	}
}
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_valign(fa_top);
