// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scSetCursor(APF){
	//Online: always your own faction's cursor, not the active player's
	var _player = obGameMaster.activePlayer;
	var _local = obGameMaster.localPlayer;
	if _local != noone && instance_exists(_local) { _player = _local; APF = _local.faction; }
	var _shadow = instance_exists(obPlayer1) && instance_exists(obPlayer2) && obPlayer1.faction == obPlayer2.faction && _player == obPlayer2;
	//Set Mouse Cursor
	switch (APF)
	{
		case "none":
			obGameMaster.cursorSprite = spDefaultCursor;
		break;
	
		case "Clan":
			obGameMaster.cursorSprite = spClanCursor;
			if _shadow { obGameMaster.cursorSprite = spClanCursorShadow; }
		break;
	
		case "Empire":
			obGameMaster.cursorSprite = spEmpireCursor;
			if _shadow { obGameMaster.cursorSprite = spEmpireCursorShadow; }
		break;
	
		case "Faeland":
			obGameMaster.cursorSprite = spFaelandCursor;
			if _shadow { obGameMaster.cursorSprite = spFaelandCursorShadow; }
		break;
	
		case "Inferno":
			obGameMaster.cursorSprite = spInfernoCursor;
			if _shadow { obGameMaster.cursorSprite = spInfernoCursorShadow; }
		break;
	
		case "Mountain":
			obGameMaster.cursorSprite = spMountainCursor;
			if _shadow { obGameMaster.cursorSprite = spMountainCursorShadow; }
		break;
	
		case "Necropolis":
			obGameMaster.cursorSprite = spNecropolisCursor;
			if _shadow { obGameMaster.cursorSprite = spNecropolisCursorShadow; }
		break;
	
		case "Tower":
			obGameMaster.cursorSprite = spTowerCursor;
			if _shadow { obGameMaster.cursorSprite = spTowerCursorShadow; }
		break;
	
		case "Ziggurat":
			obGameMaster.cursorSprite = spZigguratCursor;
			if _shadow { obGameMaster.cursorSprite = spZigguratCursorShadow; }
		break;
	}
	cursor_sprite = obGameMaster.cursorSprite;
}