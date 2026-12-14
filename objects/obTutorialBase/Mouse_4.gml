/// @desc Your selected unit attacks it (if the lesson allows it now)
if scInputLocked() { exit; } //the coach panel is under the mouse, or it's not your turn
if dead == true { exit; }
var _u = obPlayer1.selectedUnit;
if _u == noone || _u.attacks <= 0 { exit; }
if !scTutorialAllows({ type: "baseAttack", seat: 0, unit: _u.uid }) { exit; }
scBaseAttack(_u);
