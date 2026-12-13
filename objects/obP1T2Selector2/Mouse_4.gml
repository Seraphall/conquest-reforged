if obPlayer1.enAv >= 3 && obPlayer1.T2Count < obPlayer1.T2Cap
{
	sfx(snSelect);
	switch (obPlayer1.faction)
	{
		case "Empire":
			obPlayer1.deployingUnit = "Monk";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Clan":
			obPlayer1.deployingUnit = "Shaman";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Necropolis":
			obPlayer1.deployingUnit = "Ghost";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Tower":
			obPlayer1.deployingUnit = "Bladedancer";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Faeland":
			obPlayer1.deployingUnit = "Satyr";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Inferno":
			obPlayer1.deployingUnit = "Fiend";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Mountain":
			obPlayer1.deployingUnit = "Wizard";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Ziggurat":
			obPlayer1.deployingUnit = "Stalker";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
	}
}
else
{
	sfx(snError);
	instance_destroy(obP1T2Selector1);
	instance_destroy(obP1T2Selector2);
	obPlayer1.selecting = false;
}