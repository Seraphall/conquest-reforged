if obPlayer2.enAv >= 5 && obPlayer2.T3Count < obPlayer2.T3Cap
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	switch (obPlayer2.faction)
	{
		case "Empire":
			obPlayer2.deployingUnit = "Griffin";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Clan":
			obPlayer2.deployingUnit = "Ogre";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Necropolis":
			obPlayer2.deployingUnit = "Darkrider";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Tower":
			obPlayer2.deployingUnit = "Titan";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Faeland":
			obPlayer2.deployingUnit = "Druid";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Inferno":
			obPlayer2.deployingUnit = "Daemon";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Mountain":
			obPlayer2.deployingUnit = "Bear Rider";
			obGameMaster.deployTier = 3;
			instance_destroy(obP2T3Selector1);
			instance_destroy(obP2T3Selector2);
			obPlayer2.selecting = false;
			break;
		case "Ziggurat":
			obPlayer2.deployingUnit = "Slitherfang";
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