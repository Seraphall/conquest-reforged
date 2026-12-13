/// @desc
if toggle == true
{
	if obGameMaster.gameType == "MP"
	{
		if obGameMaster.activePlayer.selectedUnit != noone 
		{ 
			obGameMaster.activePlayer.selectedUnit.selected = false;
			obGameMaster.activePlayer.selectedUnit = noone; 
		}
	
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snOpenScroll, false, 0); }
	
		if room == rmStartMenu || room == rmStartMenuCampaign
		{
			toggle = false;
			obGameMaster.info++
			room_goto(rmInfoScreen);
		}
		else
		{
			game_save("RoomSave");
			toggle = false;
			obAudioMaster.placement = "menu";
			obGameMaster.info++;
			room_goto(rmInfoScreen);
		}
	}
	else
	{
		if obGameMaster.activePlayer != obPlayer2
		{
			if obGameMaster.activePlayer.selectedUnit != noone 
			{ 
				obGameMaster.activePlayer.selectedUnit.selected = false;
				obGameMaster.activePlayer.selectedUnit = noone; 
			}
	
			if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snOpenScroll, false, 0); }
	
			if room == rmStartMenu || room == rmStartMenuCampaign
			{
				toggle = false;
				obGameMaster.info++;
				room_goto(rmInfoScreen);
			}
			else
			{
				game_save("RoomSave");
				toggle = false;
				obAudioMaster.placement = "menu";
				obGameMaster.info++;
				room_goto(rmInfoScreen);
			}	
		}
	}
}









