/// @description Theme Transition (P2 -> P1)
if p2theme != p1theme
{
	audio_sound_gain(p2theme, 0, 3000);
	audio_sound_gain(p1theme, obGameMaster.bgmVol, 3000);
}