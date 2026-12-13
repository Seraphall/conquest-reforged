// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scUnitSelect(){	
	sfx(snSelect);
	if obGameMaster.activePlayer.deployingUnit != "none" { obGameMaster.activePlayer.deployingUnit = "none"; }
	if obGameMaster.activePlayer.selectedUnit != noone 
	{ 
		obGameMaster.activePlayer.selectedUnit.selected = false;
		obGameMaster.activePlayer.selectedUnit = noone; 
	}
	//Only the side whose turn it is can select its own units
	if pController == obGameMaster.activePlayer && (pController == obPlayer1 || pController == obPlayer2)
	{
		selected = true;
		pController.selectedUnit = self;
	}
}