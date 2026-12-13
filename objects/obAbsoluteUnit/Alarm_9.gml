///@desc Strike Back
//Beat 2 of an attack (see scAttack): the defender survived the hit and answers it
var _foe = retaliateFoe;
retaliateFoe = noone;
scRetaliate(_foe);
