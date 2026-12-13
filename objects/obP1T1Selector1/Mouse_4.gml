if obPlayer1.enAv >= 1 && obPlayer1.T1Count < obPlayer1.T1Cap
{
	sfx(snSelect);
	switch (obPlayer1.faction)
	{
		case "Empire":
			obPlayer1.deployingUnit = "Pikeman";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
			break;
		case "Clan":
			obPlayer1.deployingUnit = "Goblin";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
			break;
		case "Necropolis":
			obPlayer1.deployingUnit = "Skeleton"
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
			break;
		case "Tower":
			obPlayer1.deployingUnit = "Gremlin";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
			break;
		case "Faeland":
			obPlayer1.deployingUnit = "Pixie";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
			break;
		case "Inferno":
			obPlayer1.deployingUnit = "Imp";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
			break;
		case "Mountain":
			obPlayer1.deployingUnit = "Miner";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
			break;
		case "Ziggurat":
			obPlayer1.deployingUnit = "Shooter";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.alarm[0] = 15;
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