/// @desc
if obGameMaster.turnNumber >= 1 && obGameMaster.activePlayer == obPlayer2
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snP2TurnEnd, false, 7); }
	obJukebox.alarm[1] = 1;
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		obGameMaster.activePlayer.selectedUnit.selected = false;
		obGameMaster.activePlayer.selectedUnit = noone;
	}
	obGameMaster.activePlayer.deployingUnit = "none";
	obGameMaster.deployment = false;
	if obGameMaster.activePlayer.selecting == true
	{
		obGameMaster.activePlayer.selecting = false;
		if object_exists(obSelector)
		{
			instance_destroy(obSelector);	
		}
	}
	
	switch (turnCounter)
	{
		case 0:
			turnCounter = 1;
		break;
		
		case 1:
			turnCounter = 2;
		break;
		
		case 2:
			turnCounter = 3;
		break;
		
		case 3:
			turnCounter = 4;
		break;
		
		case 4:
			turnCounter = 5;
		break;
		
		case 5:
			turnCounter = 6;
		break;
		
		case 6:
			turnCounter = 0;
		break;
	}
	
	obGameMaster.activePlayer = obPlayer1;
	obGameMaster.alarm[0] = 6;
	if instance_exists(obTileChaos) { obTileChaos.alarm[1] = 6; }
	if instance_exists(obTileChaosC) { obTileChaosC.alarm[1] = 6; }
	if instance_exists(obAbsoluteUnit) 
	{
		with (obAbsoluteUnit) 
		{ 
			scUnitReset();
		}
	}
}