if obGameMaster.activePlayer == obPlayer2 && obGameMaster.turnNumber > 0
{
	sfx(snSelect);
	obPlayer2.selecting = true;
	obGameMaster.deployment = true;
	scUnitSelectT3(obPlayer2);
}

