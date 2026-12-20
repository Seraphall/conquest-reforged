/// @desc Destroyed: gone from the map (its tile frees up and it sends no more demons);
/// the last one standing wins the level
event_inherited();
LHV = MHV - HV;
if LHV > MHV { LHV = MHV; }

if HV <= 0 && dead == false
{
	dead = true;
	var _left = 0;
	with (obDemonHutH9) { if dead == false { _left++; } }
	if _left == 0
	{
		if obPlayer1Base.HV == 1
		{
			if !steam_get_achievement("NEAR_DEATH_EXPERIENCE") steam_set_achievement("NEAR_DEATH_EXPERIENCE");
		}
		obGameMaster.mission = "H10";
		scMatchEnd("P1", "objective", "H10", 30); //the banner, then the H10 briefing
	}
	else
	{
		sfx(snBaseHit, 0);
		instance_destroy();
	}
}