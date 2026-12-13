/// @description Tune
// If "On" - Play music
if on == true
{
	//Play Current Track
	if !audio_is_playing(currentTrack) && gameStart == false
	{
		audio_play_sound_on(global.BgmEmitter, currentTrack, true, 7);
	}
	
	if gameStart == true && !audio_is_playing(p1theme) && room != rmGameOver
	{
		audio_play_sound_on(global.BgmEmitter, p1theme, true, 7)
		if obGameMaster.activePlayer != obPlayer1
		{
			audio_sound_gain(p1theme, 0, 0);	
		}
	}
	
	if gameStart == true && !audio_is_playing(p2theme) && room != rmGameOver
	{
		audio_play_sound_on(global.BgmEmitter, p2theme, true, 7)
		if obGameMaster.activePlayer != obPlayer2
		{
			audio_sound_gain(p2theme, 0, 0);	
		}	
	}
	
	if gameStart == true && p1theme == p2theme
	{
		audio_sound_gain(p1theme, obGameMaster.bgmVol, 0);	
	}
	
	if room == rmGameOver && !audio_is_playing(snVictory) && !audio_is_playing(snVictory2) //If the game is over...
	{
		audio_stop_all(); //...stop all other music...
		var winSound = irandom_range(1, 2); //...pick a random victory song...
		if winSound == 1 { audio_play_sound_on(global.BgmEmitter, snVictory, true, 7); } //... and play the Game Over theme (1)
		if winSound == 2 { audio_play_sound_on(global.BgmEmitter, snVictory2, true, 7); } //... and play the Game Over theme (2)
	}
}

// If "Off" - Don't play music

if on == false
{
	obGameMaster.bgmVol = 0;
}