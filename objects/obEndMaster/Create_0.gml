/// @description Watch for Winner
//Only one may exist (it is placed in both start menus and is persistent)
if instance_number(obEndMaster) > 1 { instance_destroy(); exit; }
winner = "none";