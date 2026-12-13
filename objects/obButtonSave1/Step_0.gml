///@desc
//Only one may exist: each level places its own and this object is persistent
if instance_find(obButtonSave1, 0) != id { instance_destroy(); exit; }
if room == rmGameOver { instance_destroy(self); }
x = 556;
y = 329;