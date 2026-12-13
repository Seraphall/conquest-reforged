if scInputLocked() { exit; } //Handoff screen is up
scCommand({ type: "endTurn", seat: 0 });