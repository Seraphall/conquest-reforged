//Ignore clicks meant for a unit or for an overlapping neighbour tile
if !scTileClickOwner() { exit; }
scDeployTileClick(obPlayer2);