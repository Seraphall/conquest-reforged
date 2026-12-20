/// @desc H1: one of your villages (5 HV), placed by the level (villages, scCampaignVillages),
/// which also picks its sprite. Only the campaign enemy hits it ("villageAttack", see
/// scCommands), like a base: it doesn't strike back. Lose both and you lose the level.
/// Its hex counts as occupied (obTile Step), so nothing can stand on it.
name = "Village";
MHV = 5;
HV = 5;
LHV = 0;
dead = false;
hitFlash = 0; //frames left of the red flash after a hit