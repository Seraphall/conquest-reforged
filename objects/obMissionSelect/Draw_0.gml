/// @desc The panel, a row per mission: lit (reached), ticked (won), dimmed (locked)
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
draw_set_alpha(0.85);
draw_set_color(c_black);
draw_rectangle(panel[0], panel[1], panel[2], panel[3], false);
draw_set_alpha(1);
draw_set_color(#E86A17);
draw_rectangle(panel[0], panel[1], panel[2], panel[3], true);
draw_rectangle(panel[0] + 1, panel[1] + 1, panel[2] - 1, panel[3] - 1, true);
draw_set_color(c_white);
scDrawText(960, panel[1] + 40, scText("missions.pick"));

var _faction = obPlayer1.faction;
var _reached = scCampaignReached(_faction);
for (var i = 0; i < array_length(missions); i++)
{
	var _y = rowTop + i * rowH;
	var _open = i < _reached;
	draw_set_color(_open ? c_white : c_gray);
	draw_set_alpha(_open ? 1 : 0.6);
	draw_set_halign(fa_left);
	scDrawTextTransformed(panel[0] + 80, _y - 3, string(i + 1) + ". " + scText("mission." + missions[i]), 0.8, 0.8, 0);
	draw_set_halign(fa_center);
	draw_set_alpha(1);
	if i + 1 < _reached
	{
		//Won (the next one is reached): a tick
		draw_set_color(#7BD44A);
		draw_line_width(panel[0] + 36, _y, panel[0] + 44, _y + 8, 4);
		draw_line_width(panel[0] + 44, _y + 8, panel[0] + 58, _y - 10, 4);
	}
	else if !_open
	{
		//Locked: a small padlock
		draw_set_color(c_gray);
		draw_rectangle(panel[0] + 36, _y - 4, panel[0] + 56, _y + 12, false);
		draw_line_width(panel[0] + 40, _y - 4, panel[0] + 40, _y - 10, 3);
		draw_line_width(panel[0] + 52, _y - 4, panel[0] + 52, _y - 10, 3);
		draw_line_width(panel[0] + 39, _y - 11, panel[0] + 53, _y - 11, 3);
	}
}
draw_set_color(c_white);
draw_set_valign(fa_top);
scCampaignDifficultyDraw(); //Easy / Normal / Hard, right of the Back button
