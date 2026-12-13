if obPlayer2.enAv >= 3 &&obPlayer2.T2Count < obPlayer2.T2Cap
{
	sfx(snSelect);
	switch (obPlayer2.faction)
	{
		case "Empire":
			obPlayer2.deployingUnit = "Cavalier";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Clan":
			obPlayer2.deployingUnit = "Raider";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Necropolis":
			obPlayer2.deployingUnit = "Necromancer";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Tower":
			obPlayer2.deployingUnit = "Djinn";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Faeland":
			obPlayer2.deployingUnit = "Hunter";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Inferno":
			obPlayer2.deployingUnit = "Gog";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Mountain":
			obPlayer2.deployingUnit = "Stagbane";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Ziggurat":
			obPlayer2.deployingUnit = "Mancer";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
	}
}
else
{
	sfx(snError);
	instance_destroy(obP2T2Selector1);
	instance_destroy(obP2T2Selector2);
	obPlayer2.selecting = false;
}