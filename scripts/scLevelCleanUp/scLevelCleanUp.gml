// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scLevelCleanUp(){
	obPlayer1.turnCount = 0;
	obPlayer1.T1Count = 0;
	obPlayer1.T2Count = 0;
	obPlayer1.T3Count = 0;
	obPlayer1.enAv = 0;
	obPlayer1.enMa = 0;
	obPlayer1.enTo = 0;
	obGameMaster.turnNumber = 0;
	obNPCTurnTracker.actionCount = 0;
	obNPCTurnTracker.actionTurn = 1;
}