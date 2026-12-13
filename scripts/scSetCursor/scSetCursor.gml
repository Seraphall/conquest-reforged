// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scSetCursor(APF){
	//Set Mouse Cursor
	switch (APF)
	{
		case "none":
			cursor_sprite = spDefaultCursor;
		break;
	
		case "Clan":
			cursor_sprite = spClanCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spClanCursorShadow; }
		break;
	
		case "Empire":
			cursor_sprite = spEmpireCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spEmpireCursorShadow; }
		break;
	
		case "Faeland":
			cursor_sprite = spFaelandCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spFaelandCursorShadow; }
		break;
	
		case "Inferno":
			cursor_sprite = spInfernoCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spInfernoCursorShadow; }
		break;
	
		case "Mountain":
			cursor_sprite = spMountainCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spMountainCursorShadow; }
		break;
	
		case "Necropolis":
			cursor_sprite = spNecropolisCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spNecropolisCursorShadow; }
		break;
	
		case "Tower":
			cursor_sprite = spTowerCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spTowerCursorShadow; }
		break;
	
		case "Ziggurat":
			cursor_sprite = spZigguratCursor;
			if obPlayer1.faction == obPlayer2.faction && obGameMaster.activePlayer == obPlayer2 { cursor_sprite = spZigguratCursorShadow; }
		break;
	}
}