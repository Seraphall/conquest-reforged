if obPlayer1.enAv >= 1 && obPlayer1.T1Count < obPlayer1.T1Cap
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	switch (obPlayer1.faction)
	{
		case "Empire":
			obPlayer1.deployingUnit = "Archer";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Clan":
			obPlayer1.deployingUnit = "Centaur";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Necropolis":
			obPlayer1.deployingUnit = "Zombie";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Tower":
			obPlayer1.deployingUnit = "Mage";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Faeland":
			obPlayer1.deployingUnit = "Stag";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Inferno":
			obPlayer1.deployingUnit = "Minion";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Mountain":
			obPlayer1.deployingUnit = "Boltman";
			obGameMaster.deployTier = 1;
			instance_destroy(obP1T1Selector1);
			instance_destroy(obP1T1Selector2);
			instance_destroy(obP1T1Selector3);
			obPlayer1.selecting = false;
			break;
		case "Ziggurat":
			obPlayer1.deployingUnit = "Slasher";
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
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	instance_destroy(obP1T1Selector1);
	instance_destroy(obP1T1Selector2);
	instance_destroy(obP1T1Selector3);
	obPlayer1.selecting = false;
}