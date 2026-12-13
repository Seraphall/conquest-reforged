if obPlayer2.enAv >= 1 && obPlayer2.T1Count < obPlayer2.T1Cap
{
	sfx(snSelect);
	switch (obPlayer2.faction)
	{
		case "Empire":
			obPlayer2.deployingUnit = "Pikeman";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
		case "Clan":
			obPlayer2.deployingUnit = "Goblin";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
		case "Necropolis":
			obPlayer2.deployingUnit = "Skeleton";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
		case "Tower":
			obPlayer2.deployingUnit = "Gremlin";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
		case "Faeland":
			obPlayer2.deployingUnit = "Pixie";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
		case "Inferno":
			obPlayer2.deployingUnit = "Imp";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
		case "Mountain":
			obPlayer2.deployingUnit = "Miner";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
		case "Ziggurat":
			obPlayer2.deployingUnit = "Shooter";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.alarm[0] = 15;
			break;
	}
}
else
{
	sfx(snError);
	instance_destroy(obP2T1Selector1);
	instance_destroy(obP2T1Selector2);
	instance_destroy(obP2T1Selector3);
	obPlayer2.selecting = false;
}