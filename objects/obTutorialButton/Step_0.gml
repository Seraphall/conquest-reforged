/// @desc Lesson 9's end screen choice; the lesson list's clicks
if !arrived
{
	arrived = true;
	var _where = scTutorialArrive(); //(may leave for another menu)
	if _where == "lessons" { picking = true; depth = -10000; }
	if _where != "" && _where != "lessons" && _where != "menu" { exit; }
}
if !picking || !mouse_check_button_pressed(mb_left) { exit; }
if point_in_rectangle(mouse_x, mouse_y, btnBack[0], btnBack[1], btnBack[2], btnBack[3])
{
	sfx(snButtonClick);
	picking = false;
	exit;
}
for (var i = 0; i < 9; i++)
{
	var _y = rowTop + i * rowH;
	if point_in_rectangle(mouse_x, mouse_y, panel[0] + 20, _y - rowH / 2, panel[2] - 20, _y + rowH / 2)
	{
		sfx(snTwinkle);
		picking = false;
		scTutorialStart(i + 1);
		exit;
	}
}
