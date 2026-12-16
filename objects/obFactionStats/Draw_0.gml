/// @description Draw Unit Stats
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
if room == rmEmpireShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Pikeman");
			scDrawText(t1bX, t1y , "Archer");
			scDrawText(t1cX, t1y , "Swordsman");
			scDrawText(t23ax, t2y , "Cavalier");
			scDrawText(t23bx, t2y , "Monk");
			scDrawText(t23ax, t3y , "Griffin");
			scDrawText(t23bx, t3y , "Paladin");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Pique");
			scDrawText(t1bX, t1y , "Arqueiro");
			scDrawText(t1cX, t1y , "Espadachim");
			scDrawText(t23ax, t2y , "Cavaleiro");
			scDrawText(t23bx, t2y , "Monge");
			scDrawText(t23ax, t3y , "Grifo");
			scDrawText(t23bx, t3y , "Paladino");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Pikeman
	scDrawText(at1ax, st1y, _st[$ "Pikeman"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Pikeman"].BHV); //Health
	//Archer
	scDrawText(at1bx, st1y, _st[$ "Archer"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Archer"].BHV); //Health
	//Swordsman
	scDrawText(at1cx, st1y, _st[$ "Swordsman"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Swordsman"].BHV); //Health
	//Cavalier
	scDrawText(at23ax, st2y, _st[$ "Cavalier"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Cavalier"].BHV); //Health
	//Monk
	scDrawText(at23bx, st2y, _st[$ "Monk"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Monk"].BHV); //Health
	//Griffin
	scDrawText(at23ax, st3y, _st[$ "Griffin"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Griffin"].BHV); //Health
	//Paladin
	scDrawText(at23bx, st3y, _st[$ "Paladin"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Paladin"].BHV); //Health
}
else if room == rmClanShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Goblin");
			scDrawText(t1bX, t1y , "Centaur");
			scDrawText(t1cX, t1y , "Harpy");
			scDrawText(t23ax, t2y , "Raider");
			scDrawText(t23bx, t2y , "Shaman");
			scDrawText(t23ax, t3y , "Ogre");
			scDrawText(t23bx, t3y , "Troll");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Duende");
			scDrawText(t1bX, t1y , "Centauro");
			scDrawText(t1cX, t1y , "Harpia");
			scDrawText(t23ax, t2y , "Corsário");
			scDrawText(t23bx, t2y , "Xamã");
			scDrawText(t23ax, t3y , "Ogro");
			scDrawText(t23bx, t3y , "Troll");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Goblin
	scDrawText(at1ax, st1y, _st[$ "Goblin"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Goblin"].BHV); //Health
	//Centaur
	scDrawText(at1bx, st1y, _st[$ "Centaur"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Centaur"].BHV); //Health
	//Harpy
	scDrawText(at1cx, st1y, _st[$ "Harpy"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Harpy"].BHV); //Health
	//Raider
	scDrawText(at23ax, st2y, _st[$ "Raider"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Raider"].BHV); //Health
	//Shaman
	scDrawText(at23bx, st2y, _st[$ "Shaman"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Shaman"].BHV); //Health
	//Ogre
	scDrawText(at23ax, st3y, _st[$ "Ogre"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Ogre"].BHV); //Health
	//Troll
	scDrawText(at23bx, st3y, _st[$ "Troll"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Troll"].BHV); //Health
}
else if room == rmFaelandShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Pixie");
			scDrawText(t1bX, t1y , "Stag");
			scDrawText(t1cX, t1y , "Halfling");
			scDrawText(t23ax, t2y , "Hunter");
			scDrawText(t23bx, t2y , "Satyr");
			scDrawText(t23ax, t3y , "Druid");
			scDrawText(t23bx, t3y , "Treant");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Fada");
			scDrawText(t1bX, t1y , "Veado");
			scDrawText(t1cX, t1y , "Híbrido");
			scDrawText(t23ax, t2y , "Caçador");
			scDrawText(t23bx, t2y , "Sátiro");
			scDrawText(t23ax, t3y , "Druida");
			scDrawText(t23bx, t3y , "Ente");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Pixie
	scDrawText(at1ax, st1y, _st[$ "Pixie"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Pixie"].BHV); //Health
	//Stag
	scDrawText(at1bx, st1y, _st[$ "Stag"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Stag"].BHV); //Health
	//Halfling
	scDrawText(at1cx, st1y, _st[$ "Halfling"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Halfling"].BHV); //Health
	//Hunter
	scDrawText(at23ax, st2y, _st[$ "Hunter"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Hunter"].BHV); //Health
	//Satyr
	scDrawText(at23bx, st2y, _st[$ "Satyr"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Satyr"].BHV); //Health
	//Druid
	scDrawText(at23ax, st3y, _st[$ "Druid"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Druid"].BHV); //Health
	//Treant
	scDrawText(at23bx, st3y, _st[$ "Treant"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Treant"].BHV); //Health
}
else if room == rmInfernoShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Imp");
			scDrawText(t1bX, t1y , "Minion");
			scDrawText(t1cX, t1y , "Darkhound");
			scDrawText(t23ax, t2y , "Gog");
			scDrawText(t23bx, t2y , "Fiend");
			scDrawText(t23ax, t3y , "Daemon");
			scDrawText(t23bx, t3y , "Ifrit");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Diabinho");
			scDrawText(t1bX, t1y , "Lacaio");
			scDrawText(t1cX, t1y , "Fera Sombria");
			scDrawText(t23ax, t2y , "Gog");
			scDrawText(t23bx, t2y , "Diabólico");
			scDrawText(t23ax, t3y , "Demônio");
			scDrawText(t23bx, t3y , "Ifrit");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Imp
	scDrawText(at1ax, st1y, _st[$ "Imp"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Imp"].BHV); //Health
	//Minion
	scDrawText(at1bx, st1y, _st[$ "Minion"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Minion"].BHV); //Health
	//Darkhound
	scDrawText(at1cx, st1y, _st[$ "Darkhound"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Darkhound"].BHV); //Health
	//Gog
	scDrawText(at23ax, st2y, _st[$ "Gog"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Gog"].BHV); //Health
	//Fiend
	scDrawText(at23bx, st2y, _st[$ "Fiend"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Fiend"].BHV); //Health
	//Daemon
	scDrawText(at23ax, st3y, _st[$ "Daemon"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Daemon"].BHV); //Health
	//Ifrit
	scDrawText(at23bx, st3y, _st[$ "Ifrit"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Ifrit"].BHV); //Health
}
else if room == rmMountainShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Miner");
			scDrawText(t1bX, t1y , "Boltman");
			scDrawText(t1cX, t1y , "Spearman");
			scDrawText(t23ax, t2y , "Stagbane");
			scDrawText(t23bx, t2y , "Wizard");
			scDrawText(t23ax, t3y , "Bear Rider");
			scDrawText(t23bx, t3y , "Yeti");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Minerador");
			scDrawText(t1bX, t1y , "Ferrolho");
			scDrawText(t1cX, t1y , "Lanceiro");
			scDrawText(t23ax, t2y , "Matador de Veados");
			scDrawText(t23bx, t2y , "Feiticeiro");
			scDrawText(t23ax, t3y , "Cavaleiro Urso");
			scDrawText(t23bx, t3y , "Yeti");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Miner
	scDrawText(at1ax, st1y, _st[$ "Miner"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Miner"].BHV); //Health
	//Boltman
	scDrawText(at1bx, st1y, _st[$ "Boltman"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Boltman"].BHV); //Health
	//Spearman
	scDrawText(at1cx, st1y, _st[$ "Spearman"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Spearman"].BHV); //Health
	//Stagbane
	scDrawText(at23ax, st2y, _st[$ "Stagbane"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Stagbane"].BHV); //Health
	//Wizard
	scDrawText(at23bx, st2y, _st[$ "Wizard"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Wizard"].BHV); //Health
	//Bear Rider
	scDrawText(at23ax, st3y, _st[$ "Bear Rider"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Bear Rider"].BHV); //Health
	//Yeti
	scDrawText(at23bx, st3y, _st[$ "Yeti"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Yeti"].BHV); //Health
}
else if room == rmNecropolisShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Skeleton");
			scDrawText(t1bX, t1y , "Zombie");
			scDrawText(t1cX, t1y , "Spider");
			scDrawText(t23ax, t2y , "Necromancer");
			scDrawText(t23bx, t2y , "Ghost");
			scDrawText(t23ax, t3y , "Darkrider");
			scDrawText(t23bx, t3y , "Vampire");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Esqueleto");
			scDrawText(t1bX, t1y , "Zumbi");
			scDrawText(t1cX, t1y , "Aranha");
			scDrawText(t23ax, t2y , "Necromante");
			scDrawText(t23bx, t2y , "Fantasma");
			scDrawText(t23ax, t3y , "Cavaleiro Sombras");
			scDrawText(t23bx, t3y , "Vampiro");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Skeleton
	scDrawText(at1ax, st1y, _st[$ "Skeleton"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Skeleton"].BHV); //Health
	//Zombie
	scDrawText(at1bx, st1y, _st[$ "Zombie"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Zombie"].BHV); //Health
	//Spider
	scDrawText(at1cx, st1y, _st[$ "Spider"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Spider"].BHV); //Health
	//Necromancer
	scDrawText(at23ax, st2y, _st[$ "Necromancer"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Necromancer"].BHV); //Health
	//Ghost
	scDrawText(at23bx, st2y, _st[$ "Ghost"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Ghost"].BHV); //Health
	//Darkrider
	scDrawText(at23ax, st3y, _st[$ "Darkrider"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Darkrider"].BHV); //Health
	//Vampire
	scDrawText(at23bx, st3y, _st[$ "Vampire"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Vampire"].BHV); //Health
}
else if room == rmTowerShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Gremlin");
			scDrawText(t1bX, t1y , "Mage");
			scDrawText(t1cX, t1y , "Gargoyle");
			scDrawText(t23ax, t2y , "Djinn");
			scDrawText(t23bx, t2y , "Bladedancer");
			scDrawText(t23ax, t3y , "Titan");
			scDrawText(t23bx, t3y , "Golem");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Gremlin");
			scDrawText(t1bX, t1y , "Mago");
			scDrawText(t1cX, t1y , "Gárgula");
			scDrawText(t23ax, t2y , "Djinn");
			scDrawText(t23bx, t2y , "Dança das Espadas");
			scDrawText(t23ax, t3y , "Titã");
			scDrawText(t23bx, t3y , "Golem");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Gremlin
	scDrawText(at1ax, st1y, _st[$ "Gremlin"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Gremlin"].BHV); //Health
	//Mage
	scDrawText(at1bx, st1y, _st[$ "Mage"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Mage"].BHV); //Health
	//Gargoyle
	scDrawText(at1cx, st1y, _st[$ "Gargoyle"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Gargoyle"].BHV); //Health
	//Djinn
	scDrawText(at23ax, st2y, _st[$ "Djinn"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Djinn"].BHV); //Health
	//Bladedancer
	scDrawText(at23bx, st2y, _st[$ "Bladedancer"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Bladedancer"].BHV); //Health
	//Titan
	scDrawText(at23ax, st3y, _st[$ "Titan"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Titan"].BHV); //Health
	//Golem
	scDrawText(at23bx, st3y, _st[$ "Golem"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Golem"].BHV); //Health
}
else if room == rmZigguratShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(t1ax, t1y , "Shooter");
			scDrawText(t1bX, t1y , "Slasher");
			scDrawText(t1cX, t1y , "Wurm");
			scDrawText(t23ax, t2y , "Mancer");
			scDrawText(t23bx, t2y , "Stalker");
			scDrawText(t23ax, t3y , "Slitherfang");
			scDrawText(t23bx, t3y , "Dreadfang");
		break;
		case "brazilian":
			scDrawText(t1ax, t1y , "Atirador");
			scDrawText(t1bX, t1y , "Cortador");
			scDrawText(t1cX, t1y , "Vorme");
			scDrawText(t23ax, t2y , "Conjura");
			scDrawText(t23bx, t2y , "Perseguidor");
			scDrawText(t23ax, t3y , "Presas Cobra");
			scDrawText(t23bx, t3y , "Presas Pavorosas");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Shooter
	scDrawText(at1ax, st1y, _st[$ "Shooter"].BAV); //Attack
	scDrawText(ht1ax, st1y, _st[$ "Shooter"].BHV); //Health
	//Slasher
	scDrawText(at1bx, st1y, _st[$ "Slasher"].BAV); //Attack
	scDrawText(ht1bx, st1y, _st[$ "Slasher"].BHV); //Health
	//Wurm
	scDrawText(at1cx, st1y, _st[$ "Wurm"].BAV); //Attack
	scDrawText(ht1cx, st1y, _st[$ "Wurm"].BHV); //Health
	//Mancer
	scDrawText(at23ax, st2y, _st[$ "Mancer"].BAV); //Attack
	scDrawText(ht23ax, st2y, _st[$ "Mancer"].BHV); //Health
	//Stalker
	scDrawText(at23bx, st2y, _st[$ "Stalker"].BAV); //Attack
	scDrawText(ht23bx, st2y, _st[$ "Stalker"].BHV); //Health
	//Slitherfang
	scDrawText(at23ax, st3y, _st[$ "Slitherfang"].BAV); //Attack
	scDrawText(ht23ax, st3y, _st[$ "Slitherfang"].BHV); //Health
	//Dreadfang
	scDrawText(at23bx, st3y, _st[$ "Dreadfang"].BAV); //Attack
	scDrawText(ht23bx, st3y, _st[$ "Dreadfang"].BHV); //Health
}