if obPlayer1.enAv >= 5 && obPlayer1.T3Count < obPlayer1.T3Cap
{
	sfx(snSelect);
	switch (obPlayer1.faction)
	{
		case "Empire":
			obPlayer1.deployingUnit = "Paladin";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Clan":
			obPlayer1.deployingUnit = "Troll";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Necropolis":
			obPlayer1.deployingUnit = "Vampire";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Tower":
			obPlayer1.deployingUnit = "Golem";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Faeland":
			obPlayer1.deployingUnit = "Treant";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Inferno":
			obPlayer1.deployingUnit = "Ifrit";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Mountain":
			obPlayer1.deployingUnit = "Yeti";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Ziggurat":
			obPlayer1.deployingUnit = "Dreadfang";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
	}
}
else
{
	sfx(snError);
	instance_destroy(obP1T3Selector1);
	instance_destroy(obP1T3Selector2);
	obPlayer1.selecting = false;
}