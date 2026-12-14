/// @desc The town (placeholder: the Empire base sprite), red for a moment when hit
var _col = (hitFlash > 0) ? c_red : c_white;
draw_sprite_ext(sprite_index, 0, x, y, 1.25, 1.25, 0, _col, 1);
if hitFlash > 0 { hitFlash--; }
