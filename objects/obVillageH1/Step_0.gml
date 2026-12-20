/// @desc Burned down: gone from the map; when the last one falls, you lose the level
LHV = MHV - HV;
if LHV > MHV { LHV = MHV; }

if HV <= 0 && dead == false
{
	dead = true;
	var _left = 0;
	with (obVillageH1) { if dead == false { _left++; } }
	if _left == 0
	{
		scMatchEnd("P2", "campaignLoss", "gameover", 30); //the last one burns, the banner, then the game over screen
	}
	else
	{
		sfx(snBaseHit, 0);
		instance_destroy();
	}
}