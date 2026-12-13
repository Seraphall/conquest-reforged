if obGameMaster.activePlayer == obPlayer1 && obGameMaster.turnNumber > 0
{
	sfx(snSelect);
	obPlayer1.selecting = true;
	obGameMaster.deployment = true;
	scUnitSelectT1(obPlayer1);
}

