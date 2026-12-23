/// @desc H6's town: the settlement you hold, with its own health (20 HV). Only the
/// campaign enemy hits it ("townAttack", see scCommands), like a base: it doesn't strike
/// back. If it falls you lose the level (Step).
/// Its hex counts as occupied (obTile Step), so nothing can stand on it.
name = "Town";
MHV = 20;
HV = 20;
dead = false;
hitFlash = 0; //frames left of the red flash after a hit