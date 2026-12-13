// Inherit the parent event
event_inherited();
if obGameMaster.activePlayer == obPlayer2 && myTurn == obNPCTurnTracker.actionTurn && turnTaken == false
{
	turnTaken = true;
	alarm[0] = 15;
}