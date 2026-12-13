//Ignore clicks meant for a unit or for an overlapping neighbour tile
if !scTileClickOwner() { exit; }

if obGameMaster.deployment == true && obGameMaster.activePlayer == obPlayer1 && occupied == false && obGameMaster.activePlayer.deployingUnit != "none"
{
	scDeploy(obPlayer1, obGameMaster.deployTier);	
}
else if obGameMaster.activePlayer == obPlayer1 && occupied == false && occupier == noone && obGameMaster.activePlayer.deployingUnit == "none"
{
	if obGameMaster.activePlayer.selectedUnit != noone
	{
		if obGameMaster.activePlayer.selectedUnit.tile == "D"
		{ 
			if obGameMaster.sfxVol > 0
			{
				switch (sprite_index)
				{
					case spGrass:
						audio_play_sound_on(global.SfxEmitter, snMoveGrass, false, 7);
						break;
					case spGrass2:
						audio_play_sound_on(global.SfxEmitter, snMoveGrass, false, 7);
						break;
					case spScorched:
						audio_play_sound_on(global.SfxEmitter, snMoveDirt, false, 7);
						break;
					case spScorched2:
						audio_play_sound_on(global.SfxEmitter, snMoveDirt, false, 7);
						break;
					case spWasteland:
						audio_play_sound_on(global.SfxEmitter, snMoveStone, false, 7);
						break;
					case spWasteland2:
						audio_play_sound_on(global.SfxEmitter, snMoveStone, false, 7);
						break;
					case spDirt:
						audio_play_sound_on(global.SfxEmitter, snMoveDirt, false, 7);
						break;
					case spDirt2:
						audio_play_sound_on(global.SfxEmitter, snMoveDirt, false, 7);
						break;
					case spSand:
						audio_play_sound_on(global.SfxEmitter, snMoveSand, false, 7);
						break;
					case spSand2:
						audio_play_sound_on(global.SfxEmitter, snMoveSand, false, 7);
						break;
					case spFaeland:
						audio_play_sound_on(global.SfxEmitter, snMoveGrass, false, 7);
						break;
					case spFaeland2:
						audio_play_sound_on(global.SfxEmitter, snMoveGrass, false, 7);
						break;
					case spSwamp:
						audio_play_sound_on(global.SfxEmitter, snMoveSwamp, false, 7);
						break;
					case spSwamp2:
						audio_play_sound_on(global.SfxEmitter, snMoveSwamp, false, 7);
						break;
					case spSnow:
						audio_play_sound_on(global.SfxEmitter, snMoveSnow, false, 7);
						break;
					case spSnow2:
						audio_play_sound_on(global.SfxEmitter, snMoveSnow, false, 7);
						break;
					case spWasteland3:
						audio_play_sound_on(global.SfxEmitter, snMoveStone, false, 7);
						break;
				}
			}
			occupier = obGameMaster.activePlayer.selectedUnit;
			obGameMaster.activePlayer.selectedUnit.x = x;
			obGameMaster.activePlayer.selectedUnit.y = y;
			alarm[0] = 15;
		}
	}
}