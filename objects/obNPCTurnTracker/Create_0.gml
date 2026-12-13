/// @desc
if instance_number(obNPCTurnTracker) > 1 { instance_destroy(); exit; } //Only one may exist; "exit" stops the extra copy from running the rest of Create
actionCount = 0;
actionTurn = 1;