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
	if turnCounter == 0 { turnCounter = 1; }
	else if turnCounter == 1 { turnCounter = 2; }
	else if turnCounter == 2 { turnCounter = 0; }
	obGameMaster.activePlayer = obPlayer1;
	obGameMaster.alarm[0] = 6;
	if instance_exists(obTileChaos) { obTileChaos.alarm[1] = 6; }
	if instance_exists(obTileChaosC) { obTileChaosC.alarm[1] = 6; }
	if instance_exists(obAbsoluteUnit) 
	{
		with (obAbsoluteUnit) 
		{ 
			if pController == obPlayer1 { scUnitReset(); }
		}
	}
}