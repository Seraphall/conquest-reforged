/// @desc
if inst_FB62D5F_1.occupied == false 
{ 
	goblin = instance_create_depth(inst_FB62D5F_1.x, inst_FB62D5F_1.y, 0, obGoblinH1);
	goblin.pController = obPlayer2;
}
else if inst_3CB812C8_1.occupied == false 
{	
	goblin = instance_create_depth(inst_3CB812C8_1.x, inst_3CB812C8_1.y, 0, obGoblinH1);
	goblin.pController = obPlayer2;
}
else if inst_28DCD0AE_1.occupied == false 
{
	goblin = instance_create_depth(inst_28DCD0AE_1.x, inst_28DCD0AE_1.y, 0, obGoblinH1);
	goblin.pController = obPlayer2;
}