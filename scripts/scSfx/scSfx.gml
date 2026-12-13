/// Play a sound effect on the SFX emitter, unless sound effects are off.
/// Replaces: if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snd, false, priority); }
function sfx(_snd, _priority = 7)
{
	//Online: the other player's actions out of sight are silent (see scCommand)
	if (variable_global_exists("sfxMuted") && global.sfxMuted) { return -1; }
	//...and so is anything a unit hidden in the fog does on its own (dying, effects)
	if ((obGameMaster.localPlayer != noone || obGameMaster.gameType == "SP") && instance_exists(id) && (object_index == obAbsoluteUnit || object_is_ancestor(object_index, obAbsoluteUnit)) && !visible) { return -1; }
	if (obGameMaster.sfxVol > 0) { return audio_play_sound_on(global.SfxEmitter, _snd, false, _priority); }
	return -1;
}
