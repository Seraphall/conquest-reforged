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
	if obPlayer2.enAv == 10
	{
		if 	!steam_get_achievement("RICHY_RICH") steam_set_achievement("RICHY RICH");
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