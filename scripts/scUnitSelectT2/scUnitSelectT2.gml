// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scUnitSelectT2(AP){
	var dpth = -9000;
	if AP.deployingUnit != "none" { AP.deployingUnit = "none"; }
	if AP == obPlayer1
	{
		if instance_exists(obSelector) { instance_destroy(obSelector); }
		if instance_exists(obUpgrade) { instance_destroy(obUpgrade); }
		instance_create_depth(520, 770, dpth, obP1T2Selector1);
		instance_create_depth(520, 840, dpth, obP1T2Selector2);
		if obGameMaster.upgradesOn == true
		{
			if obGameMaster.t2Up == true { instance_create_depth(600, 770, dpth, obP1T2Upgrade1); }
			if obGameMaster.t2Up == true { instance_create_depth(600, 840, dpth, obP1T2Upgrade2); }
		}
	}
	
	if AP == obPlayer2
	{
		if instance_exists(obSelector) { instance_destroy(obSelector); }
		if instance_exists(obUpgrade) { instance_destroy(obUpgrade); }
		instance_create_depth(1390, 770, dpth, obP2T2Selector1);
		instance_create_depth(1390, 840, dpth, obP2T2Selector2);
		if obGameMaster.upgradesOn == true
		{
			if obGameMaster.t2Up == true { instance_create_depth(1315, 770, dpth, obP2T2Upgrade1); }
			if obGameMaster.t2Up == true { instance_create_depth(1315, 840, dpth, obP2T2Upgrade2); }
		}
	}
}