/// @desc H6's town: the settlement you hold. It shares your base's health: every
/// hit it takes comes off your base (the "townAttack" command, see scCommands).
/// Its hex counts as occupied (obTile Step), so nothing can stand on it.
name = "Town";
HV = 99; //only a scratch value: scBaseAttack rolls against it, the hit goes to your base
MHV = 99;
hitFlash = 0; //frames left of the red flash after a hit
