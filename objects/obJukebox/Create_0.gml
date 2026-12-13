/// @description Initialize
if instance_number(obJukebox) > 1 { instance_destroy(); exit; } //Only one may exist; "exit" stops the extra copy from running the rest of Create

//Turn On
on = true;

//Set Game State
gameStart = false;

//Set Current Track
currentTrack = snTitle;

//Set Player Themes
p1theme = undefined;
p2theme = undefined;

//Create Audio Emitters
//(Reused after a restart instead of leaking new ones)
if !variable_global_exists("SfxEmitter") || !audio_emitter_exists(global.SfxEmitter) { global.SfxEmitter = audio_emitter_create(); }
if !variable_global_exists("BgmEmitter") || !audio_emitter_exists(global.BgmEmitter) { global.BgmEmitter = audio_emitter_create(); }

//Play the title theme
audio_play_sound_on(global.BgmEmitter, snTitle, true, 7);