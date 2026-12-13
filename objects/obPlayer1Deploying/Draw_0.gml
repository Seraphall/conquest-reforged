if obGameMaster.activePlayer == obPlayer1 &&  obPlayer1.deployingUnit != "none"
{
	scDeploymentVisual(obPlayer1.deployingUnit, obPlayer1);
	draw_self();
	draw_set_font(fnDeploying);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	scDeploymentName(obPlayer1.deployingUnit) 
	draw_set_font(fnGame);
}