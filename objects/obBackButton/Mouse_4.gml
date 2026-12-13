if scMenuLocked() { exit; } //Online: waiting on the other player
sfx(snFactionSelect);
obInfo.toggle = true;
obInfo.roomType = "menu";
obAudioMaster.placement = "menu";
room_goto(rmStartMenu);