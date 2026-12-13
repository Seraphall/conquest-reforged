if pController == obPlayer1
{
	if Tier = 1 { obPlayer1.T1Count--; }
	if Tier = 2 { obPlayer1.T2Count--; }
	if Tier = 3 { obPlayer1.T3Count--; }
	if commander == true { obPlayer1.command = false; }
	if recycle == true 
	{ 
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snEnergize, false, 0); }
		obPlayer1.enAv++; 
	}
	if obPlayer1.selectedUnit == self { obPlayer1.selectedUnit = noone; }
}
else if pController == obPlayer2
{
	if Tier = 1 { obPlayer2.T1Count--; }
	if Tier = 2 { obPlayer2.T2Count--; }
	if Tier = 3 { obPlayer2.T3Count--; }
	if commander == true { obPlayer2.command = false; }
	if recycle == true 
	{ 
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snEnergize, false, 0); }
		obPlayer2.enAv++; 
	}
	if obPlayer2.selectedUnit == self { obPlayer2.selectedUnit = noone; }
}
