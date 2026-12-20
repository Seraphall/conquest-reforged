/// @desc The village, red for a moment when hit, and its health pips (as H9's huts)
var _col = (hitFlash > 0) ? c_red : c_white;
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, _col, 1);
if hitFlash > 0 { hitFlash--; }
var xOffset = 25 * (MHV - 1) / 2; //centred over the village
for(var i = 0; i < MHV; i++)
{
	draw_sprite(spHealthIcon, 0, x + xOffset, y - 40);
	xOffset -= 25;
}
xOffset = 25 * (MHV - 1) / 2;
for(var i = 0; i < LHV; i++)
{
	draw_sprite(spHealthIconEmpty, 0, x + xOffset, y - 40);
	xOffset -= 25;
}