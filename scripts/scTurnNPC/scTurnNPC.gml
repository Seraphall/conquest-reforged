// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scTurnNPC(level){
	switch (level)
	{
		case rmLevelH1:
			obOrcCampH1.alarm[0] = 10;
		break;
		
		case rmLevelH2:
			obOrcCampH2.alarm[0] = 10;
		break;
		
		case rmLevelH3:
			obOrcStrongholdH3.alarm[0] = 10;
		break;
		
		case rmLevelH4:
			obDestinationH4.alarm[0] = 10;
		break;
	}
}