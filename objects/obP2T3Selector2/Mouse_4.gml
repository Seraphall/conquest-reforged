if obPlayer2.enAv >= 5 && obPlayer2.T3Count < obPlayer2.T3Cap
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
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
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	instance_destroy(obP2T3Selector1);
	instance_destroy(obP2T3Selector2);
	obPlayer2.selecting = false;
}