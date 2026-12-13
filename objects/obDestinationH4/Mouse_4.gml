/// @desc

if obPlayer1.selectedUnit != noone
{
	if obPlayer1.selectedUnit.name == "Ryelius"
	{
		if obPlayer1.selectedUnit.moves > 0
		{
			if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snCommander, false, 0); }
			HV = 0;
		}
	}
}