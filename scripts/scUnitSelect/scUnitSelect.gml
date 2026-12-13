// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scUnitSelect(){	
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	if obGameMaster.activePlayer.deployingUnit != "none" { obGameMaster.activePlayer.deployingUnit = "none"; }
	if obGameMaster.activePlayer.selectedUnit != noone 
	{ 
		obGameMaster.activePlayer.selectedUnit.selected = false;
		obGameMaster.activePlayer.selectedUnit = noone; 
	}
	if pController == obPlayer1 && obGameMaster.activePlayer == obPlayer1
	{
		selected = true;
		obPlayer1.selectedUnit = self;
	}
	else if pController == obPlayer2 && obGameMaster.activePlayer == obPlayer2
	{
		selected = true;
		obPlayer2.selectedUnit = self;	
	}
}