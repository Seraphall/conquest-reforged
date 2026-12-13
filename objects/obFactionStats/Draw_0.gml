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
			draw_text(t1ax, t1y , "Pikeman");
			draw_text(t1bX, t1y , "Archer");
			draw_text(t1cX, t1y , "Swordsman");
			draw_text(t23ax, t2y , "Cavalier");
			draw_text(t23bx, t2y , "Monk");
			draw_text(t23ax, t3y , "Griffin");
			draw_text(t23bx, t3y , "Paladin");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Pique");
			draw_text(t1bX, t1y , "Arqueiro");
			draw_text(t1cX, t1y , "Espadachim");
			draw_text(t23ax, t2y , "Cavaleiro");
			draw_text(t23bx, t2y , "Monge");
			draw_text(t23ax, t3y , "Grifo");
			draw_text(t23bx, t3y , "Paladino");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Pikeman
	draw_text(at1ax, st1y, _st[$ "Pikeman"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Pikeman"].BHV); //Health
	//Archer
	draw_text(at1bx, st1y, _st[$ "Archer"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Archer"].BHV); //Health
	//Swordsman
	draw_text(at1cx, st1y, _st[$ "Swordsman"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Swordsman"].BHV); //Health
	//Cavalier
	draw_text(at23ax, st2y, _st[$ "Cavalier"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Cavalier"].BHV); //Health
	//Monk
	draw_text(at23bx, st2y, _st[$ "Monk"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Monk"].BHV); //Health
	//Griffin
	draw_text(at23ax, st3y, _st[$ "Griffin"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Griffin"].BHV); //Health
	//Paladin
	draw_text(at23bx, st3y, _st[$ "Paladin"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Paladin"].BHV); //Health
}
else if room == rmClanShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(t1ax, t1y , "Goblin");
			draw_text(t1bX, t1y , "Centaur");
			draw_text(t1cX, t1y , "Harpy");
			draw_text(t23ax, t2y , "Raider");
			draw_text(t23bx, t2y , "Shaman");
			draw_text(t23ax, t3y , "Ogre");
			draw_text(t23bx, t3y , "Troll");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Duende");
			draw_text(t1bX, t1y , "Centauro");
			draw_text(t1cX, t1y , "Harpia");
			draw_text(t23ax, t2y , "Corsário");
			draw_text(t23bx, t2y , "Xamã");
			draw_text(t23ax, t3y , "Ogro");
			draw_text(t23bx, t3y , "Troll");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Goblin
	draw_text(at1ax, st1y, _st[$ "Goblin"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Goblin"].BHV); //Health
	//Centaur
	draw_text(at1bx, st1y, _st[$ "Centaur"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Centaur"].BHV); //Health
	//Harpy
	draw_text(at1cx, st1y, _st[$ "Harpy"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Harpy"].BHV); //Health
	//Raider
	draw_text(at23ax, st2y, _st[$ "Raider"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Raider"].BHV); //Health
	//Shaman
	draw_text(at23bx, st2y, _st[$ "Shaman"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Shaman"].BHV); //Health
	//Ogre
	draw_text(at23ax, st3y, _st[$ "Ogre"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Ogre"].BHV); //Health
	//Troll
	draw_text(at23bx, st3y, _st[$ "Troll"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Troll"].BHV); //Health
}
else if room == rmFaelandShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(t1ax, t1y , "Pixie");
			draw_text(t1bX, t1y , "Stag");
			draw_text(t1cX, t1y , "Halfling");
			draw_text(t23ax, t2y , "Hunter");
			draw_text(t23bx, t2y , "Satyr");
			draw_text(t23ax, t3y , "Druid");
			draw_text(t23bx, t3y , "Treant");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Fada");
			draw_text(t1bX, t1y , "Veado");
			draw_text(t1cX, t1y , "Híbrido");
			draw_text(t23ax, t2y , "Caçador");
			draw_text(t23bx, t2y , "Sátiro");
			draw_text(t23ax, t3y , "Druida");
			draw_text(t23bx, t3y , "Ente");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Pixie
	draw_text(at1ax, st1y, _st[$ "Pixie"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Pixie"].BHV); //Health
	//Stag
	draw_text(at1bx, st1y, _st[$ "Stag"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Stag"].BHV); //Health
	//Halfling
	draw_text(at1cx, st1y, _st[$ "Halfling"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Halfling"].BHV); //Health
	//Hunter
	draw_text(at23ax, st2y, _st[$ "Hunter"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Hunter"].BHV); //Health
	//Satyr
	draw_text(at23bx, st2y, _st[$ "Satyr"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Satyr"].BHV); //Health
	//Druid
	draw_text(at23ax, st3y, _st[$ "Druid"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Druid"].BHV); //Health
	//Treant
	draw_text(at23bx, st3y, _st[$ "Treant"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Treant"].BHV); //Health
}
else if room == rmInfernoShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(t1ax, t1y , "Imp");
			draw_text(t1bX, t1y , "Minion");
			draw_text(t1cX, t1y , "Darkhound");
			draw_text(t23ax, t2y , "Gog");
			draw_text(t23bx, t2y , "Fiend");
			draw_text(t23ax, t3y , "Daemon");
			draw_text(t23bx, t3y , "Ifrit");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Diabinho");
			draw_text(t1bX, t1y , "Lacaio");
			draw_text(t1cX, t1y , "Fera Sombria");
			draw_text(t23ax, t2y , "Gog");
			draw_text(t23bx, t2y , "Diabólico");
			draw_text(t23ax, t3y , "Demônio");
			draw_text(t23bx, t3y , "Ifrit");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Imp
	draw_text(at1ax, st1y, _st[$ "Imp"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Imp"].BHV); //Health
	//Minion
	draw_text(at1bx, st1y, _st[$ "Minion"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Minion"].BHV); //Health
	//Darkhound
	draw_text(at1cx, st1y, _st[$ "Darkhound"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Darkhound"].BHV); //Health
	//Gog
	draw_text(at23ax, st2y, _st[$ "Gog"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Gog"].BHV); //Health
	//Fiend
	draw_text(at23bx, st2y, _st[$ "Fiend"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Fiend"].BHV); //Health
	//Daemon
	draw_text(at23ax, st3y, _st[$ "Daemon"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Daemon"].BHV); //Health
	//Ifrit
	draw_text(at23bx, st3y, _st[$ "Ifrit"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Ifrit"].BHV); //Health
}
else if room == rmMountainShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(t1ax, t1y , "Miner");
			draw_text(t1bX, t1y , "Boltman");
			draw_text(t1cX, t1y , "Spearman");
			draw_text(t23ax, t2y , "Stagbane");
			draw_text(t23bx, t2y , "Wizard");
			draw_text(t23ax, t3y , "Bear Rider");
			draw_text(t23bx, t3y , "Yeti");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Minerador");
			draw_text(t1bX, t1y , "Ferrolho");
			draw_text(t1cX, t1y , "Lanceiro");
			draw_text(t23ax, t2y , "Matador de Veados");
			draw_text(t23bx, t2y , "Feiticeiro");
			draw_text(t23ax, t3y , "Cavaleiro Urso");
			draw_text(t23bx, t3y , "Yeti");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Miner
	draw_text(at1ax, st1y, _st[$ "Miner"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Miner"].BHV); //Health
	//Boltman
	draw_text(at1bx, st1y, _st[$ "Boltman"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Boltman"].BHV); //Health
	//Spearman
	draw_text(at1cx, st1y, _st[$ "Spearman"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Spearman"].BHV); //Health
	//Stagbane
	draw_text(at23ax, st2y, _st[$ "Stagbane"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Stagbane"].BHV); //Health
	//Wizard
	draw_text(at23bx, st2y, _st[$ "Wizard"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Wizard"].BHV); //Health
	//Bear Rider
	draw_text(at23ax, st3y, _st[$ "Bear Rider"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Bear Rider"].BHV); //Health
	//Yeti
	draw_text(at23bx, st3y, _st[$ "Yeti"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Yeti"].BHV); //Health
}
else if room == rmNecropolisShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(t1ax, t1y , "Skeleton");
			draw_text(t1bX, t1y , "Zombie");
			draw_text(t1cX, t1y , "Spider");
			draw_text(t23ax, t2y , "Necromancer");
			draw_text(t23bx, t2y , "Ghost");
			draw_text(t23ax, t3y , "Darkrider");
			draw_text(t23bx, t3y , "Vampire");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Esqueleto");
			draw_text(t1bX, t1y , "Zumbi");
			draw_text(t1cX, t1y , "Aranha");
			draw_text(t23ax, t2y , "Necromante");
			draw_text(t23bx, t2y , "Fantasma");
			draw_text(t23ax, t3y , "Cavaleiro Sombras");
			draw_text(t23bx, t3y , "Vampiro");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Skeleton
	draw_text(at1ax, st1y, _st[$ "Skeleton"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Skeleton"].BHV); //Health
	//Zombie
	draw_text(at1bx, st1y, _st[$ "Zombie"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Zombie"].BHV); //Health
	//Spider
	draw_text(at1cx, st1y, _st[$ "Spider"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Spider"].BHV); //Health
	//Necromancer
	draw_text(at23ax, st2y, _st[$ "Necromancer"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Necromancer"].BHV); //Health
	//Ghost
	draw_text(at23bx, st2y, _st[$ "Ghost"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Ghost"].BHV); //Health
	//Darkrider
	draw_text(at23ax, st3y, _st[$ "Darkrider"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Darkrider"].BHV); //Health
	//Vampire
	draw_text(at23bx, st3y, _st[$ "Vampire"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Vampire"].BHV); //Health
}
else if room == rmTowerShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(t1ax, t1y , "Gremlin");
			draw_text(t1bX, t1y , "Mage");
			draw_text(t1cX, t1y , "Gargoyle");
			draw_text(t23ax, t2y , "Djinn");
			draw_text(t23bx, t2y , "Bladedancer");
			draw_text(t23ax, t3y , "Titan");
			draw_text(t23bx, t3y , "Golem");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Gremlin");
			draw_text(t1bX, t1y , "Mago");
			draw_text(t1cX, t1y , "Gárgula");
			draw_text(t23ax, t2y , "Djinn");
			draw_text(t23bx, t2y , "Dança das Espadas");
			draw_text(t23ax, t3y , "Titã");
			draw_text(t23bx, t3y , "Golem");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Gremlin
	draw_text(at1ax, st1y, _st[$ "Gremlin"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Gremlin"].BHV); //Health
	//Mage
	draw_text(at1bx, st1y, _st[$ "Mage"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Mage"].BHV); //Health
	//Gargoyle
	draw_text(at1cx, st1y, _st[$ "Gargoyle"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Gargoyle"].BHV); //Health
	//Djinn
	draw_text(at23ax, st2y, _st[$ "Djinn"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Djinn"].BHV); //Health
	//Bladedancer
	draw_text(at23bx, st2y, _st[$ "Bladedancer"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Bladedancer"].BHV); //Health
	//Titan
	draw_text(at23ax, st3y, _st[$ "Titan"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Titan"].BHV); //Health
	//Golem
	draw_text(at23bx, st3y, _st[$ "Golem"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Golem"].BHV); //Health
}
else if room == rmZigguratShowcase
{
	//Names
	draw_set_font(fnGame);
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(t1ax, t1y , "Shooter");
			draw_text(t1bX, t1y , "Slasher");
			draw_text(t1cX, t1y , "Wurm");
			draw_text(t23ax, t2y , "Mancer");
			draw_text(t23bx, t2y , "Stalker");
			draw_text(t23ax, t3y , "Slitherfang");
			draw_text(t23bx, t3y , "Dreadfang");
		break;
		case "brazilian":
			draw_text(t1ax, t1y , "Atirador");
			draw_text(t1bX, t1y , "Cortador");
			draw_text(t1cX, t1y , "Vorme");
			draw_text(t23ax, t2y , "Conjura");
			draw_text(t23bx, t2y , "Perseguidor");
			draw_text(t23ax, t3y , "Presas Cobra");
			draw_text(t23bx, t3y , "Presas Pavorosas");
		break;
	}
	//Stats
	var _st = scUnitStats(); //numbers come from the unit stats table
	draw_set_font(fnAudioButtons2);
	//Shooter
	draw_text(at1ax, st1y, _st[$ "Shooter"].BAV); //Attack
	draw_text(ht1ax, st1y, _st[$ "Shooter"].BHV); //Health
	//Slasher
	draw_text(at1bx, st1y, _st[$ "Slasher"].BAV); //Attack
	draw_text(ht1bx, st1y, _st[$ "Slasher"].BHV); //Health
	//Wurm
	draw_text(at1cx, st1y, _st[$ "Wurm"].BAV); //Attack
	draw_text(ht1cx, st1y, _st[$ "Wurm"].BHV); //Health
	//Mancer
	draw_text(at23ax, st2y, _st[$ "Mancer"].BAV); //Attack
	draw_text(ht23ax, st2y, _st[$ "Mancer"].BHV); //Health
	//Stalker
	draw_text(at23bx, st2y, _st[$ "Stalker"].BAV); //Attack
	draw_text(ht23bx, st2y, _st[$ "Stalker"].BHV); //Health
	//Slitherfang
	draw_text(at23ax, st3y, _st[$ "Slitherfang"].BAV); //Attack
	draw_text(ht23ax, st3y, _st[$ "Slitherfang"].BHV); //Health
	//Dreadfang
	draw_text(at23bx, st3y, _st[$ "Dreadfang"].BAV); //Attack
	draw_text(ht23bx, st3y, _st[$ "Dreadfang"].BHV); //Health
}