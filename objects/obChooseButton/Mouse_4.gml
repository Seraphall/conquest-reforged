if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snFactionSelect, false, 7); }
if obGameMaster.activePlayer == obPlayer1
{ 
	switch (room)
	{
		case rmEmpireShowcase:
			obPlayer1.faction = "Empire";
		break;
		case rmClanShowcase:
			obPlayer1.faction = "Clan";
		break;
		case rmFaelandShowcase:
			obPlayer1.faction = "Faeland";
		break;
		case rmInfernoShowcase:
			obPlayer1.faction = "Inferno";
		break;
		case rmMountainShowcase:
			obPlayer1.faction = "Mountain";
		break;
		case rmNecropolisShowcase:
			obPlayer1.faction = "Necropolis";
		break;
		case rmTowerShowcase:
			obPlayer1.faction = "Tower";
		break;
		case rmZigguratShowcase:
			obPlayer1.faction = "Ziggurat";
		break;
	}
	with(obJukebox) { scP1Theme(obPlayer1.faction); }
	obInfo.toggle = true;
	obInfo.roomType = "menu";
	obGameMaster.activePlayer = obPlayer2;
	obAudioMaster.placement = "menu";
	room_goto(rmStartMenu);
}
else if obGameMaster.activePlayer == obPlayer2
{
	switch (room)
	{
		case rmEmpireShowcase:
			obPlayer2.faction = "Empire";
			obGameMaster.tileTheme = "grasslands";
		break;
		case rmClanShowcase:
			obPlayer2.faction = "Clan";
			obGameMaster.tileTheme = "dirt";
		break;
		case rmFaelandShowcase:
			obPlayer2.faction = "Faeland";
			obGameMaster.tileTheme = "faeland";
		break;
		case rmInfernoShowcase:
			obPlayer2.faction = "Inferno";
			obGameMaster.tileTheme = "scorched";
		break;
		case rmMountainShowcase:
			obPlayer2.faction = "Mountain";
			obGameMaster.tileTheme = "snowy";
		break;
		case rmNecropolisShowcase:
			obPlayer2.faction = "Necropolis";
			obGameMaster.tileTheme = "wasteland";
		break;
		case rmTowerShowcase:
			obPlayer2.faction = "Tower";
			obGameMaster.tileTheme = "desert";
		break;
		case rmZigguratShowcase:
			obPlayer2.faction = "Ziggurat";
			obGameMaster.tileTheme = "swamp";
		break;
	}
	with(obJukebox) { scP2Theme(obPlayer2.faction); }
	obInfo.toggle = true;
	obInfo.roomType = "game";
	audio_stop_sound(obJukebox.currentTrack);
	obJukebox.currentTrack = snMapSelect;
	obGameMaster.activePlayer = obPlayer1;
	obAudioMaster.placement = "game";
	room_goto(rmAroundTheMountain);
}