if obPlayer1.enAv >= 3 && obPlayer1.T2Count < obPlayer1.T2Cap
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSelect, false, 7); }
	switch (obPlayer1.faction)
	{
		case "Empire":
			obPlayer1.deployingUnit = "Cavalier";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Clan":
			obPlayer1.deployingUnit = "Raider";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Necropolis":
			obPlayer1.deployingUnit = "Necromancer";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Tower":
			obPlayer1.deployingUnit = "Djinn";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Faeland":
			obPlayer1.deployingUnit = "Hunter";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Inferno":
			obPlayer1.deployingUnit = "Gog";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Mountain":
			obPlayer1.deployingUnit = "Stagbane";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
		case "Ziggurat":
			obPlayer1.deployingUnit = "Mancer";
			obGameMaster.deployTier = 2;
			instance_destroy(obP1T2Selector1);
			instance_destroy(obP1T2Selector2);
			obPlayer1.selecting = false;
			break;
	}
}
else
{
	if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snError, false, 7); }
	instance_destroy(obP1T2Selector1);
	instance_destroy(obP1T2Selector2);
	obPlayer1.selecting = false;
}