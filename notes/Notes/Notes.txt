Notes
/////
Fix sudden-ness of game/levels ending
Keep an eye on NCPTurnTracker and the turnExists function with relation to the NPC base spawning units and adding to the turnCount stack


LH5 
---
- All units under the command of Voranthos have Undying
- Defense: Necromancer x2, Darkrider x2, Ghost x2 (All custom)
- Offense: Alternate Skeleton & Zombie waves (unupgraded x2, upgraded x2, custom x1)

Unit Changes
////////////


Ideas
/////
Add unit stats to a control object to streamline the updating/display of unit stats

Code Snips
//////////

- Sound Effects
if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snSound, false, 0); }

- Switch
switch (check)
{
	case arg:
		code;
	break;
}