/// @description Deselect Unit
// You can write your code in this editor
if scTutorialPanelHit() { exit; } //a click on the tutorial coach panel (Next...) keeps the selection
if !position_meeting(mouse_x, mouse_y, obAbsoluteUnit) && activePlayer.selectedUnit != noone
{
	activePlayer.selectedUnit.selected = false;
	activePlayer.selectedUnit = noone;	
}