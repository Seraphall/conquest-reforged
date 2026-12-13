/// @function scTileClickOwner()
/// @description Call at the top of a tile's Left Pressed event. Returns true
///              only if this tile should handle the click.
///
/// GameMaker runs the Left Pressed event on EVERY instance whose mask is under
/// the mouse, all in the same step. Tile masks are wider than the hex spacing
/// (96px sprites, 72px column spacing) and unit sprites spill over the edge of
/// their own hex, so one click can land on a unit AND on a neighbouring empty
/// tile. If the unit's event ran first it selected itself, then the neighbour
/// tile saw a selected unit within range and moved it there. Whether it
/// happened depended on exactly where you clicked and on instance order, which
/// is why it looked random.
function scTileClickOwner(){
	//Handoff screen is up
	if scInputLocked() { return false; }
	//A unit under the cursor owns the click (select / heal / attack / energize)
	if position_meeting(mouse_x, mouse_y, obAbsoluteUnit) { return false; }
	//Only the tile whose centre is closest to the cursor (the hex actually
	//clicked) handles it, so overlapping tile masks can't both react
	if instance_nearest(mouse_x, mouse_y, obTile) != id { return false; }
	return true;
}
