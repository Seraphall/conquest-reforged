/// @description Music Toggle
if obJukebox.on == true 
{ 
	bv = obGameMaster.bgmVol;
	obJukebox.on = false;
	sfx(snButtonClick);
}
else 
{ 
	obJukebox.on = true; 
	obGameMaster.bgmVol = bv;
	sfx(snButtonClick);
}