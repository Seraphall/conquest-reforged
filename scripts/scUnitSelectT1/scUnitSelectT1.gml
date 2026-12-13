// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scUnitSelectT1(AP){
	var dpth = -9000;
	if AP.deployingUnit != "none" { AP.deployingUnit = "none"; }
	if AP == obPlayer1
	{
		if instance_exists(obSelector) { instance_destroy(obSelector); }
		if instance_exists(obUpgrade) { instance_destroy(obUpgrade); }
		instance_create_depth(520, 700, dpth, obP1T1Selector1);
		instance_create_depth(520, 770, dpth, obP1T1Selector2);
		instance_create_depth(520, 840, dpth, obP1T1Selector3);
		if obGameMaster.upgradesOn == true
		{
			if obGameMaster.t1Up == true { instance_create_depth(600, 700, dpth, obP1T1Upgrade1); }
			if obGameMaster.t1Up == true { instance_create_depth(600, 770, dpth, obP1T1Upgrade2); }
			if obGameMaster.t1Up == true { instance_create_depth(600, 840, dpth, obP1T1Upgrade3); }
		}
	}
	
	if AP == obPlayer2
	{
		if instance_exists(obSelector) { instance_destroy(obSelector); }
		if instance_exists(obUpgrade) { instance_destroy(obUpgrade); }
		instance_create_depth(1390, 700, dpth, obP2T1Selector1);
		instance_create_depth(1390, 770, dpth, obP2T1Selector2);
		instance_create_depth(1390, 840, dpth, obP2T1Selector3);
		if obGameMaster.upgradesOn == true
		{
			if obGameMaster.t1Up == true { instance_create_depth(1315, 700, dpth, obP2T1Upgrade1); }
			if obGameMaster.t1Up == true { instance_create_depth(1315, 770, dpth, obP2T1Upgrade2); }
			if obGameMaster.t1Up == true { instance_create_depth(1315, 840, dpth, obP2T1Upgrade3); }
		}
	}
}