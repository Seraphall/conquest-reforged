if obPlayer1.enAv >= 5 && obPlayer1.T3Count < obPlayer1.T3Cap
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	switch (obPlayer1.faction)
	{
		case "Empire":
			obPlayer1.deployingUnit = "Griffin";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Clan":
			obPlayer1.deployingUnit = "Ogre";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Necropolis":
			obPlayer1.deployingUnit = "Darkrider";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Tower":
			obPlayer1.deployingUnit = "Titan";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Faeland":
			obPlayer1.deployingUnit = "Druid";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Inferno":
			obPlayer1.deployingUnit = "Daemon";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Mountain":
			obPlayer1.deployingUnit = "Bear Rider";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
		case "Ziggurat":
			obPlayer1.deployingUnit = "Slitherfang";
			obGameMaster.deployTier = 3;
			instance_destroy(obP1T3Selector1);
			instance_destroy(obP1T3Selector2);
			obPlayer1.selecting = false;
			break;
	}
}
else
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	instance_destroy(obP1T3Selector1);
	instance_destroy(obP1T3Selector2);
	obPlayer1.selecting = false;
}