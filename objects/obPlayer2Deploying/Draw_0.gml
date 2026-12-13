if obGameMaster.activePlayer == obPlayer2 && obPlayer2.deployingUnit != "none"
{
	scDeploymentVisual(obPlayer2.deployingUnit, obPlayer2);
	image_xscale = -1;
	draw_self();
	draw_set_font(fnDeploying);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	scDeploymentName(obPlayer2.deployingUnit) 
	draw_set_font(fnGame);
}