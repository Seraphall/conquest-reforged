if obPlayer2.enAv >= 1 && obPlayer2.T1Count < obPlayer2.T1Cap
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	switch (obPlayer2.faction)
	{
		case "Empire":
			obPlayer2.deployingUnit = "Archer";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
		case "Clan":
			obPlayer2.deployingUnit = "Centaur";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
		case "Necropolis":
			obPlayer2.deployingUnit = "Zombie";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
		case "Tower":
			obPlayer2.deployingUnit = "Mage";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
		case "Faeland":
			obPlayer2.deployingUnit = "Stag";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
		case "Inferno":
			obPlayer2.deployingUnit = "Minion";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
		case "Mountain":
			obPlayer2.deployingUnit = "Boltman";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
		case "Ziggurat":
			obPlayer2.deployingUnit = "Slasher";
			obGameMaster.deployTier = 1;
			instance_destroy(obP2T1Selector1);
			instance_destroy(obP2T1Selector2);
			instance_destroy(obP2T1Selector3);
			obPlayer2.selecting = false;
			break;
	}
}
else
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	instance_destroy(obP2T1Selector1);
	instance_destroy(obP2T1Selector2);
	instance_destroy(obP2T1Selector3);
	obPlayer2.selecting = false;
}