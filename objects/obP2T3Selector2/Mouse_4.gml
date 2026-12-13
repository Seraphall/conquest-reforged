if obPlayer2.enAv >= 5 && obPlayer2.T3Count < obPlayer2.T3Cap
{
	sfx(snSelect);
	switch (obPlayer2.faction)
	{
		case "Empire":
			obPlayer2.deployingUnit = "Paladin";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Clan":
			obPlayer2.deployingUnit = "Troll";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Necropolis":
			obPlayer2.deployingUnit = "Vampire";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Tower":
			obPlayer2.deployingUnit = "Golem";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Faeland":
			obPlayer2.deployingUnit = "Treant";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Inferno":
			obPlayer2.deployingUnit = "Ifrit";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Mountain":
			obPlayer2.deployingUnit = "Yeti";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Ziggurat":
			obPlayer2.deployingUnit = "Dreadfang";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
	}
}
else
{
	sfx(snError);
	instance_destroy(obP2T3Selector1);
	instance_destroy(obP2T3Selector2);
	obPlayer2.selecting = false;
}