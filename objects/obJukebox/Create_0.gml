/// @description Initialize
if instance_number(obJukebox) > 1 { instance_destroy(self); }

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
global.SfxEmitter = audio_emitter_create();
global.BgmEmitter = audio_emitter_create();

//Play the title theme
audio_play_sound_on(global.BgmEmitter, snTitle, true, 7);