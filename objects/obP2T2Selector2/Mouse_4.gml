if obPlayer2.enAv >= 3 && obPlayer2.T2Count < obPlayer2.T2Cap
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	switch (obPlayer2.faction)
	{
		case "Empire":
			obPlayer2.deployingUnit = "Monk";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Clan":
			obPlayer2.deployingUnit = "Shaman";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Necropolis":
			obPlayer2.deployingUnit = "Ghost";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Tower":
			obPlayer2.deployingUnit = "Bladedancer";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Faeland":
			obPlayer2.deployingUnit = "Satyr";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Inferno":
			obPlayer2.deployingUnit = "Fiend";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Mountain":
			obPlayer2.deployingUnit = "Wizard";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
		case "Ziggurat":
			obPlayer2.deployingUnit = "Stalker";
			obGameMaster.deployTier = 2;
			instance_destroy(obP2T2Selector1);
			instance_destroy(obP2T2Selector2);
			obPlayer2.selecting = false;
			break;
	}
}
else
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	instance_destroy(obP2T2Selector1);
	instance_destroy(obP2T2Selector2);
	obPlayer2.selecting = false;
}