/// @desc LAN: the "host address" prompt was answered
if async_load[? "id"] != dialog { exit; }
dialog = -1;
if state != "joining" { exit; }
if async_load[? "status"] && string_length(async_load[? "result"]) > 0 { scNetLanJoin(async_load[? "result"]); }
else { state = "off"; }