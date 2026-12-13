if obGameMaster.turnNumber >= 1 && obGameMaster.activePlayer == obPlayer1
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snP1TurnEnd, false, 7); }
	obJukebox.alarm[0] = 1;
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
	if obPlayer1.enAv ==  10 && obGameMaster.gameType == "MP"
	{
		if 	!steam_get_achievement("RICHY_RICH") steam_set_achievement("RICHY_RICH");
	}
	obGameMaster.activePlayer = obPlayer2;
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
	if instance_exists(obNPC) { obNPC.counter = 0; }
}