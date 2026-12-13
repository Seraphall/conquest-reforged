/// @desc Back to Faction Select
sfx(snButtonClick);
obPlayer1.faction = "none";
obPlayer2.faction = "none";
scSetCursor("none");
scJukeboxTrack(snStartMenu);
scMenuUi("menu", "menu");
room_goto(rmStartMenuCampaign);