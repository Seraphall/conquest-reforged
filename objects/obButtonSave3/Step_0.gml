///@desc Set Position
//Only one may exist: each level places its own and this object is persistent
if instance_find(obButtonSave3, 0) != id { instance_destroy(); exit; }
if room == rmGameOver { instance_destroy(self); }
x = 1096;
y = 329;