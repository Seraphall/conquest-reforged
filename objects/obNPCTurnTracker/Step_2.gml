/// @desc
if scCampaignActive() { exit; } //data levels: the campaign director runs the enemy turn (scCampaign)
if actionTurn == actionCount + 2 { actionTurn = 0; }
if actionTurn == 0
{
	actionTurn++;
	scTurnNPC(room);
}
var turnExists = false;
with (obNPC)
{
	if obNPCTurnTracker.actionTurn == myTurn { turnExists = true; }	
}
if obGameMaster.activePlayer == obPlayer2 && turnExists == true && alarm[0] == -1 { alarm[0] = global.turnTime; }
if turnExists == false && alarm[0] == -1 { alarm[0] = 1; }
if obGameMaster.activePlayer == obPlayer1 { alarm[0] = -1; }