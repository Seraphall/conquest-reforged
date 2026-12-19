/// Hex grid helpers
///
/// Every map is laid out on the same grid of flat-topped hexes:
///  - columns are 72px apart, starting at x = 15
///  - rows are 84px apart; even columns sit 42px lower than odd ones
///    (odd columns start at y = 37, even columns at y = 79)
/// So a tile or unit position can be turned into a (col, row) pair, and two
/// positions into a distance counted in hexes: 1 = neighbours, 2 = one hex
/// between them, and so on.
///
/// This replaces pixel checks like distance_to_object(...) <= 55, which
/// depended on each sprite's collision box (and so on which animation was
/// playing) rather than on the board.

#macro HEX_X0 15
#macro HEX_Y0 37
#macro HEX_COL_W 72
#macro HEX_ROW_H 84

/// Column of the hex under a pixel position
function scHexCol(_x)
{
	return round((_x - HEX_X0) / HEX_COL_W);
}

/// Row of the hex under a pixel position
function scHexRow(_x, _y)
{
	var _c = scHexCol(_x);
	var _yOff = ((_c & 1) == 0) ? (HEX_ROW_H / 2) : 0;
	return round((_y - HEX_Y0 - _yOff) / HEX_ROW_H);
}

/// Pixel centre of a hex (inverse of scHexCol/scHexRow)
function scHexX(_c)
{
	return HEX_X0 + _c * HEX_COL_W;
}

function scHexY(_c, _r)
{
	var _yOff = ((_c & 1) == 0) ? (HEX_ROW_H / 2) : 0;
	return HEX_Y0 + _yOff + _r * HEX_ROW_H;
}

/// Distance in hexes between two pixel positions
function scHexDistanceXY(_x1, _y1, _x2, _y2)
{
	var _c1 = scHexCol(_x1), _r1 = scHexRow(_x1, _y1);
	var _c2 = scHexCol(_x2), _r2 = scHexRow(_x2, _y2);
	//Offset (col, row) -> cube coordinates; even columns are the shifted ones
	var _q1 = _c1, _s1 = _r1 - ((_c1 + (_c1 & 1)) div 2);
	var _q2 = _c2, _s2 = _r2 - ((_c2 + (_c2 & 1)) div 2);
	var _dq = _q1 - _q2;
	var _ds = _s1 - _s2;
	return max(abs(_dq), abs(_ds), abs(_dq + _ds));
}

/// Distance in hexes between two instances (units, tiles, NPC buildings...)
function scHexDistance(_a, _b)
{
	return scHexDistanceXY(_a.x, _a.y, _b.x, _b.y);
}

/// The tile instance at a hex, or noone
function scHexTileAt(_c, _r)
{
	//Nearest tile origin, not instance_position: tile masks overlap their neighbours
	var _x = scHexX(_c), _y = scHexY(_c, _r);
	var _t = instance_nearest(_x, _y, obTile);
	if _t == noone || point_distance(_x, _y, _t.x, _t.y) > 20 { return noone; }
	return _t;
}

/// How far a unit can see and shoot, in hexes.
/// Melee units: 1 (their neighbours). Ranged units: 2.
/// The old pixel checks were 55 / 130 / 140 (Spider); with the unit sprites'
/// collision boxes those came out to exactly 1, 2 and 2 hexes, the Spider's
/// larger number only making up for its flatter sprite. Change it here if a
/// unit should see or shoot further.
function scUnitRange(_unit)
{
	if (_unit.ranged) { return 2; }
	return 1;
}

/// Room Start (not a loaded save): every unit placed in the room editor moves to
/// the centre of the tile it was dropped on (the nearest one), so it doesn't need
/// to be lined up by hand. Called from obGameMaster Room Start.
function scUnitSnapRoomStart()
{
	with (obAbsoluteUnit)
	{
		var _c = scHexCol(x);
		var _r = scHexRow(x, y);
		x = scHexX(_c);
		y = scHexY(_c, _r);
	}
}
