/// @desc
if instance_number(obInfo) > 1 { instance_destroy(); exit; } //Only one may exist; "exit" stops the extra copy from running the rest of Create
toggle = true;
roomType = "menu";