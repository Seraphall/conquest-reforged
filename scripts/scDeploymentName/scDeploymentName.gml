// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scDeploymentName(name){
	switch (obGameMaster.lang)
	{
		case "english":
			scDrawText(x, y + 30, name);
			break;
		case "brazilian":
			draw_set_font(fnGuide);
			switch (name)
			{
				case "Pikeman":
					scDrawText(x, y, "Pique")
				break;
				case "Archer":
					scDrawText(x, y, "Arqueiro")
				break;
				case "Swordsman":
					scDrawText(x, y, "Espadachim")
				break;
				case "Cavalier":
					scDrawText(x, y, "Cavaleiro")
				break;
				case "Monk":
					scDrawText(x, y, "Monge")
				break;
				case "Griffin":
					scDrawText(x, y, "Grifo")
				break;
				case "Paladin":
					scDrawText(x, y, "Paladino")
				break;
				case "Goblin":
					scDrawText(x, y, "Duende")
				break;
				case "Centaur":
					scDrawText(x, y, "Centauro")
				break;
				case "Harpy":
					scDrawText(x, y, "Harpia")
				break;
				case "Raider":
					scDrawText(x, y, "Corsário")
				break;
				case "Shaman":
					scDrawText(x, y, "Xamã")
				break;
				case "Ogre":
					scDrawText(x, y, "Ogro")
				break;
				case "Troll":
					scDrawText(x, y, "Troll")
				break;
				case "Pixie":
					scDrawText(x, y, "Fada")
				break;
				case "Halfling":
					scDrawText(x, y, "Híbrido")
				break;
				case "Stag":
					scDrawText(x, y, "Veado")
				break;
				case "Hunter":
					scDrawText(x, y, "Caçador")
				break;
				case "Satyr":
					scDrawText(x, y, "Sátiro")
				break;
				case "Druid":
					scDrawText(x, y, "Druida")
				break;
				case "Treant":
					scDrawText(x, y, "Ente")
				break;
				case "Imp":
					scDrawText(x, y, "Diabinho")
				break;
				case "Minion":
					scDrawText(x, y, "Lacaio")
				break;
				case "Darkhound":
					scDrawText(x, y, "Fera Sombria")
				break;
				case "Fiend":
					scDrawText(x, y, "Diabólico")
				break;
				case "Gog":
					scDrawText(x, y, "Gog")
				break;
				case "Daemon":
					scDrawText(x, y, "Demônio")
				break;
				case "Ifrit":
					scDrawText(x, y, "Ifrit")
				break;
				case "Boltman":
					scDrawText(x, y, "Ferrolho")
				break;
				case "Miner":
					scDrawText(x, y, "Minerador")
				break;
				case "Spearman":
					scDrawText(x, y, "Lanceiro")
				break;
				case "Wizard":
					scDrawText(x, y, "Feiticeiro")
				break;
				case "Stagbane":
					scDrawText(x, y, "Matador de Veados")
				break;
				case "Yeti":
					scDrawText(x, y, "Yeti")
				break;
				case "Bear Rider":
					scDrawText(x, y, "Cavaleiro Urso")
				break;
				case "Skeleton":
					scDrawText(x, y, "Esqueleto")
				break;
				case "Zombie":
					scDrawText(x, y, "Zumbi")
				break;
				case "Spider":
					scDrawText(x, y, "Aranha")
				break;
				case "Ghost":
					scDrawText(x, y, "Fantasma")
				break;
				case "Necromancer":
					scDrawText(x, y, "Necromante")
				break;
				case "Darkrider":
					scDrawText(x, y, "Cavaleiro Sombras")
				break;
				case "Vampire":
					scDrawText(x, y, "Vampiro")
				break;
				case "Gremlin":
					scDrawText(x, y, "Gremlin")
				break;
				case "Mage":
					scDrawText(x, y, "Mago")
				break;
				case "Gargoyle":
					scDrawText(x, y, "Gárgula")
				break;
				case "Bladedancer":
					scDrawText(x, y, "Dança das Espadas")
				break;
				case "Djinn":
					scDrawText(x, y, "Djinn")
				break;
				case "Golem":
					scDrawText(x, y, "Golem")
				break;
				case "Titan":
					scDrawText(x, y, "Titã")
				break;
				case "Slasher":
					scDrawText(x, y, "Cortador")
				break;
				case "Shooter":
					scDrawText(x, y, "Atirador")
				break;
				case "Wurm":
					scDrawText(x, y, "Vorme")
				break;
				case "Stalker":
					scDrawText(x, y, "Perseguidor")
				break;
				case "Mancer":
					scDrawText(x, y, "Conjura")
				break;
				case "Dreadfang":
					scDrawText(x, y, "Presas Pavorosas")
				break;
				case "Slitherfang":
					scDrawText(x, y, "Presas Cobra")
				break;
			}
				
	}
}