/// @desc Destroyed: the level is won
event_inherited();
LHV = MHV - HV;
if LHV > MHV { LHV = MHV; }

if HV <= 0 && dead == false
{
	dead = true; //(it sends no more waves)
	if obPlayer1Base.HV == 1
	{
		if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
	}
	scMatchEnd("P1", "objective", "gameover", 30); //the banner, then the game over screen (H10 is the last mission so far)
}