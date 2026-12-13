//Checks & Parameters
enMa = obGameMaster.pEnergy; // Set Max Energy to Game Master's Value
T1Cap = obGameMaster.t1Limit; // Set T1 Limit
T2Cap = obGameMaster.t2Limit; // Set T2 Limit
T3Cap = obGameMaster.t3Limit; // Set T3 Limit
if enAv > enTo { enAv = enTo; } // Don't let Energy go over max
if enAv < 0 { enAv = 0; } // Don't let Energy go under 0

//Unlock "Me and THIS Army!" Achievement
if T1Cap == 9 && T2Cap == 5 && T3Cap == 3
{
	if T1Count == T1Cap && T2Count == T2Cap && T3Count == T3Cap
	{
		if !steam_get_achievement("ME_AND_THIS_ARMY") steam_set_achievement("ME_AND_THIS_ARMY");
	}
}