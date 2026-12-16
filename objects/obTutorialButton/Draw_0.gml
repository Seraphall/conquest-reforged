/// @desc Drawn like the Campaign button, with "New?" above it and "Start here!" below
draw_self();
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
scDrawText(x, y - 5, scText("title.tutorial"));
scDrawText(x, y - 60, scText("title.new"));
scDrawText(x, y + 50, scText("title.startHere"));

//The lesson list: a tick beside each lesson you've finished
if picking
{
	draw_set_alpha(0.85);
	draw_set_color(c_black);
	draw_rectangle(panel[0], panel[1], panel[2], panel[3], false);
	draw_set_alpha(1);
	draw_set_color(#E86A17);
	draw_rectangle(panel[0], panel[1], panel[2], panel[3], true);
	draw_rectangle(panel[0] + 1, panel[1] + 1, panel[2] - 1, panel[3] - 1, true);
	scDrawText(960, panel[1] + 32, scText("tut.pick"));
	var _done = scTutorialProgress();
	for (var i = 0; i < 9; i++)
	{
		var _y = rowTop + i * rowH;
		draw_set_color(_done[i] ? c_white : c_ltgray);
		draw_set_halign(fa_left);
		scDrawTextTransformed(panel[0] + 70, _y - 3, scText("tut" + string(i + 1) + ".title"), 0.8, 0.8, 0);
		draw_set_halign(fa_center);
		if _done[i]
		{
			//A tick
			draw_set_color(#7BD44A);
			draw_line_width(panel[0] + 34, _y, panel[0] + 42, _y + 8, 4);
			draw_line_width(panel[0] + 42, _y + 8, panel[0] + 56, _y - 10, 4);
		}
	}
	draw_set_color(c_ltgray);
	draw_rectangle(btnBack[0], btnBack[1], btnBack[2], btnBack[3], true);
	scDrawTextTransformed((btnBack[0] + btnBack[2]) / 2, (btnBack[1] + btnBack[3]) / 2 - 3, scText("tut.back"), 0.8, 0.8, 0);
	draw_set_color(c_white);
}
draw_set_valign(fa_top);
