///@desc Restart Game
room_goto(rmTitleScreen);
if instance_exists(obJukebox) { instance_destroy(obJukebox); }
if instance_exists(obPlayer1) { instance_destroy(obPlayer1); }
if instance_exists(obPlayer2) { instance_destroy(obPlayer2); }
if instance_exists(obAudioMaster) { instance_destroy(obAudioMaster); }
if instance_exists(obEndMaster) { instance_destroy(obEndMaster); }
if instance_exists(obButtonSave1) { instance_destroy(obButtonSave1); }
if instance_exists(obButtonSave2) { instance_destroy(obButtonSave2); }
if instance_exists(obButtonSave3) { instance_destroy(obButtonSave3); }
if instance_exists(obButtonSave4) { instance_destroy(obButtonSave4); }
if instance_exists(obInfo) { instance_destroy(obInfo); }
if instance_exists(obSongChanger) { instance_destroy(obSongChanger); }
if instance_exists(obNPCTurnTracker) { instance_destroy(obNPCTurnTracker); }
if instance_exists(obGameMaster) { instance_destroy(obGameMaster); }
audio_emitter_free(global.SfxEmitter);
audio_emitter_free(global.BgmEmitter);