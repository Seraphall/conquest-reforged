/// @desc The base and its health pips: 10, in two rows of 5 (a single row would
/// spill over the hexes either side)
if visible == true
{
	draw_self();
	var _perRow = 5;
	for(var i = 0; i < MHV; i++)
	{
		var _row = i div _perRow;
		var _inRow = min(_perRow, MHV - _row * _perRow);
		var _col = i mod _perRow;
		var _x = x + 25 * (_inRow - 1) / 2 - 25 * _col; //centred over the base, filled right to left
		var _y = y - 52 + 22 * _row;
		var _lost = i < LHV; //the lost ones show empty, from the right of the top row (as the huts' row)
		draw_sprite(_lost ? spHealthIconEmpty : spHealthIcon, 0, _x, _y);
	}
}