/// @description Theme Transition (P1 -> P2)
if p1theme != p2theme
{
	audio_sound_gain(p1theme, 0, 3000);
	audio_sound_gain(p2theme, obGameMaster.bgmVol, 3000);
}