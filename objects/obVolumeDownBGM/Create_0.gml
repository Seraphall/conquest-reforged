/// @description There Can Only Be One
event_inherited();
if instance_number(obVolumeDownBGM) > 1 { instance_destroy(); exit; } //Only one may exist; "exit" stops the extra copy from running the rest of Create

clickTime = 0;



