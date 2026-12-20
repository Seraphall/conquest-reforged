/// @desc The village, red for a moment when hit, and its health (one heart with the number)
var _col = (hitFlash > 0) ? c_red : c_white;
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, _col, 1);
if hitFlash > 0 { hitFlash--; }
scBuildingHealthDraw(); //one heart with the number, bottom right like a unit's