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
	draw_set_font(fnAudioButtons2);
	//Pikeman
	draw_text(at1ax, st1y, 2); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Archer
	draw_text(at1bx, st1y, 2); //Attack
	draw_text(ht1bx, st1y, 2); //Health
	//Swordsman
	draw_text(at1cx, st1y, 1); //Attack
	draw_text(ht1cx, st1y, 3); //Health
	//Cavalier
	draw_text(at23ax, st2y, 3); //Attack
	draw_text(ht23ax, st2y, 5); //Health
	//Monk
	draw_text(at23bx, st2y, 2); //Attack
	draw_text(ht23bx, st2y, 4); //Health
	//Griffin
	draw_text(at23ax, st3y, 6); //Attack
	draw_text(ht23ax, st3y, 7); //Health
	//Paladin
	draw_text(at23bx, st3y, 6); //Attack
	draw_text(ht23bx, st3y, 6); //Health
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
	draw_set_font(fnAudioButtons2);
	//Goblin
	draw_text(at1ax, st1y, 2); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Centaur
	draw_text(at1bx, st1y, 2); //Attack
	draw_text(ht1bx, st1y, 2); //Health
	//Harpy
	draw_text(at1cx, st1y, 1); //Attack
	draw_text(ht1cx, st1y, 2); //Health
	//Raider
	draw_text(at23ax, st2y, 4); //Attack
	draw_text(ht23ax, st2y, 4); //Health
	//Shaman
	draw_text(at23bx, st2y, 3); //Attack
	draw_text(ht23bx, st2y, 3); //Health
	//Ogre
	draw_text(at23ax, st3y, 6); //Attack
	draw_text(ht23ax, st3y, 8); //Health
	//Troll
	draw_text(at23bx, st3y, 5); //Attack
	draw_text(ht23bx, st3y, 10); //Health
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
	draw_set_font(fnAudioButtons2);
	//Pixie
	draw_text(at1ax, st1y, 1); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Stag
	draw_text(at1bx, st1y, 1); //Attack
	draw_text(ht1bx, st1y, 2); //Health
	//Halfling
	draw_text(at1cx, st1y, 1); //Attack
	draw_text(ht1cx, st1y, 3); //Health
	//Hunter
	draw_text(at23ax, st2y, 2); //Attack
	draw_text(ht23ax, st2y, 4); //Health
	//Satyr
	draw_text(at23bx, st2y, 5); //Attack
	draw_text(ht23bx, st2y, 5); //Health
	//Druid
	draw_text(at23ax, st3y, 5); //Attack
	draw_text(ht23ax, st3y, 6); //Health
	//Treant
	draw_text(at23bx, st3y, 5); //Attack
	draw_text(ht23bx, st3y, 10); //Health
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
	draw_set_font(fnAudioButtons2);
	//Imp
	draw_text(at1ax, st1y, 2); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Minion
	draw_text(at1bx, st1y, 1); //Attack
	draw_text(ht1bx, st1y, 3); //Health
	//Darkhound
	draw_text(at1cx, st1y, 1); //Attack
	draw_text(ht1cx, st1y, 2); //Health
	//Gog
	draw_text(at23ax, st2y, 3); //Attack
	draw_text(ht23ax, st2y, 3); //Health
	//Fiend
	draw_text(at23bx, st2y, 4); //Attack
	draw_text(ht23bx, st2y, 2); //Health
	//Daemon
	draw_text(at23ax, st3y, 8); //Attack
	draw_text(ht23ax, st3y, 6); //Health
	//Ifrit
	draw_text(at23bx, st3y, 7); //Attack
	draw_text(ht23bx, st3y, 6); //Health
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
	draw_set_font(fnAudioButtons2);
	//Miner
	draw_text(at1ax, st1y, 1); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Boltman
	draw_text(at1bx, st1y, 2); //Attack
	draw_text(ht1bx, st1y, 2); //Health
	//Spearman
	draw_text(at1cx, st1y, 2); //Attack
	draw_text(ht1cx, st1y, 2); //Health
	//Stagbane
	draw_text(at23ax, st2y, 5); //Attack
	draw_text(ht23ax, st2y, 5); //Health
	//Wizard
	draw_text(at23bx, st2y, 2); //Attack
	draw_text(ht23bx, st2y, 4); //Health
	//Bear Rider
	draw_text(at23ax, st3y, 5); //Attack
	draw_text(ht23ax, st3y, 9); //Health
	//Yeti
	draw_text(at23bx, st3y, 8); //Attack
	draw_text(ht23bx, st3y, 6); //Health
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
	draw_set_font(fnAudioButtons2);
	//Skeleton
	draw_text(at1ax, st1y, 2); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Zombie
	draw_text(at1bx, st1y, 1); //Attack
	draw_text(ht1bx, st1y, 3); //Health
	//Spider
	draw_text(at1cx, st1y, 1); //Attack
	draw_text(ht1cx, st1y, 3); //Health
	//Necromancer
	draw_text(at23ax, st2y, 3); //Attack
	draw_text(ht23ax, st2y, 3); //Health
	//Ghost
	draw_text(at23bx, st2y, 5); //Attack
	draw_text(ht23bx, st2y, 3); //Health
	//Darkrider
	draw_text(at23ax, st3y, 6); //Attack
	draw_text(ht23ax, st3y, 7); //Health
	//Vampire
	draw_text(at23bx, st3y, 5); //Attack
	draw_text(ht23bx, st3y, 10); //Health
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
	draw_set_font(fnAudioButtons2);
	//Gremlin
	draw_text(at1ax, st1y, 2); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Mage
	draw_text(at1bx, st1y, 1); //Attack
	draw_text(ht1bx, st1y, 2); //Health
	//Gargoyle
	draw_text(at1cx, st1y, 2); //Attack
	draw_text(ht1cx, st1y, 2); //Health
	//Djinn
	draw_text(at23ax, st2y, 2); //Attack
	draw_text(ht23ax, st2y, 4); //Health
	//Bladedancer
	draw_text(at23bx, st2y, 4); //Attack
	draw_text(ht23bx, st2y, 6); //Health
	//Titan
	draw_text(at23ax, st3y, 6); //Attack
	draw_text(ht23ax, st3y, 6); //Health
	//Golem
	draw_text(at23bx, st3y, 5); //Attack
	draw_text(ht23bx, st3y, 7); //Health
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
	draw_set_font(fnAudioButtons2);
	//Shooter
	draw_text(at1ax, st1y, 2); //Attack
	draw_text(ht1ax, st1y, 2); //Health
	//Slasher
	draw_text(at1bx, st1y, 2); //Attack
	draw_text(ht1bx, st1y, 2); //Health
	//Wurm
	draw_text(at1cx, st1y, 1); //Attack
	draw_text(ht1cx, st1y, 1); //Health
	//Mancer
	draw_text(at23ax, st2y, 3); //Attack
	draw_text(ht23ax, st2y, 3); //Health
	//Stalker
	draw_text(at23bx, st2y, 5); //Attack
	draw_text(ht23bx, st2y, 3); //Health
	//Slitherfang
	draw_text(at23ax, st3y, 8); //Attack
	draw_text(ht23ax, st3y, 6); //Health
	//Dreadfang
	draw_text(at23bx, st3y, 6); //Attack
	draw_text(ht23bx, st3y, 8); //Health
}