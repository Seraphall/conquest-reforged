/// @desc Init
event_inherited();
terrain = "none";
var coin = choose(1, 2);
if coin == 1 { passable = "true"; }
else { passable = "false"; }
if coin == 1 { scRandomPass(); }
else { scRandomImpass(); }

