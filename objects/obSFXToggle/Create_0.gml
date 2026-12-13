/// @description Initialize
event_inherited();
if instance_number(obSFXToggle) > 1 { instance_destroy(); exit; } //Only one may exist; "exit" stops the extra copy from running the rest of Create

sv = obGameMaster.sfxVol;



