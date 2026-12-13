if obPlayer1.enAv >= 1 && obPlayer1.T1Count < obPlayer1.T1Cap
{
	sfx(snSelect);
	switch (obPlayer1.faction)
	{
		case "Empire":
			obPlayer1.deployingUnit = "Swordsman";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Clan":
			obPlayer1.deployingUnit = "Harpy";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Necropolis":
			obPlayer1.deployingUnit = "Spider";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Tower":
			obPlayer1.deployingUnit = "Gargoyle";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Faeland":
			obPlayer1.deployingUnit = "Halfling";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Inferno":
			obPlayer1.deployingUnit = "Darkhound";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Mountain":
			obPlayer1.deployingUnit = "Spearman";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Ziggurat":
			obPlayer1.deployingUnit = "Wurm";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
	}
}
else
{
	sfx(snError);
	instance_destroy(obP1T1Selector1);
	instance_destroy(obP1T1Selector2);
	instance_destroy(obP1T1Selector3);
	obPlayer1.selecting = false;
}