/// Play a sound effect on the SFX emitter, unless sound effects are off.
/// Replaces: if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snd, false, priority); }
function sfx(_snd, _priority = 7)
{
	if (obGameMaster.sfxVol > 0) { return audio_play_sound_on(global.SfxEmitter, _snd, false, _priority); }
	return -1;
}
