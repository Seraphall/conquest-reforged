/// @desc
if scMenuLocked() { exit; } //Online: waiting on the other player
sfx(snOpenScroll, 0);
obInfo.toggle = false;
room_goto(rmOptions);