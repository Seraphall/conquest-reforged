// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scDeploymentName(name){
	switch (obGameMaster.lang)
	{
		case "english":
			draw_text(x, y + 30, name);
			break;
		case "brazilian":
			draw_set_font(fnGuide);
			switch (name)
			{
				case "Pikeman":
					draw_text(x, y, "Pique")
				break;
				case "Archer":
					draw_text(x, y, "Arqueiro")
				break;
				case "Swordsman":
					draw_text(x, y, "Espadachim")
				break;
				case "Cavalier":
					draw_text(x, y, "Cavaleiro")
				break;
				case "Monk":
					draw_text(x, y, "Monge")
				break;
				case "Griffin":
					draw_text(x, y, "Grifo")
				break;
				case "Paladin":
					draw_text(x, y, "Paladino")
				break;
				case "Goblin":
					draw_text(x, y, "Duende")
				break;
				case "Centaur":
					draw_text(x, y, "Centauro")
				break;
				case "Harpy":
					draw_text(x, y, "Harpia")
				break;
				case "Raider":
					draw_text(x, y, "Corsário")
				break;
				case "Shaman":
					draw_text(x, y, "Xamã")
				break;
				case "Ogre":
					draw_text(x, y, "Ogro")
				break;
				case "Troll":
					draw_text(x, y, "Troll")
				break;
				case "Pixie":
					draw_text(x, y, "Fada")
				break;
				case "Halfling":
					draw_text(x, y, "Híbrido")
				break;
				case "Stag":
					draw_text(x, y, "Veado")
				break;
				case "Hunter":
					draw_text(x, y, "Caçador")
				break;
				case "Satyr":
					draw_text(x, y, "Sátiro")
				break;
				case "Druid":
					draw_text(x, y, "Druida")
				break;
				case "Treant":
					draw_text(x, y, "Ente")
				break;
				case "Imp":
					draw_text(x, y, "Diabinho")
				break;
				case "Minion":
					draw_text(x, y, "Lacaio")
				break;
				case "Darkhound":
					draw_text(x, y, "Fera Sombria")
				break;
				case "Fiend":
					draw_text(x, y, "Diabólico")
				break;
				case "Gog":
					draw_text(x, y, "Gog")
				break;
				case "Daemon":
					draw_text(x, y, "Demônio")
				break;
				case "Ifrit":
					draw_text(x, y, "Ifrit")
				break;
				case "Boltman":
					draw_text(x, y, "Ferrolho")
				break;
				case "Miner":
					draw_text(x, y, "Minerador")
				break;
				case "Spearman":
					draw_text(x, y, "Lanceiro")
				break;
				case "Wizard":
					draw_text(x, y, "Feiticeiro")
				break;
				case "Stagbane":
					draw_text(x, y, "Matador de Veados")
				break;
				case "Yeti":
					draw_text(x, y, "Yeti")
				break;
				case "Bear Rider":
					draw_text(x, y, "Cavaleiro Urso")
				break;
				case "Skeleton":
					draw_text(x, y, "Esqueleto")
				break;
				case "Zombie":
					draw_text(x, y, "Zumbi")
				break;
				case "Spider":
					draw_text(x, y, "Aranha")
				break;
				case "Ghost":
					draw_text(x, y, "Fantasma")
				break;
				case "Necromancer":
					draw_text(x, y, "Necromante")
				break;
				case "Darkrider":
					draw_text(x, y, "Cavaleiro Sombras")
				break;
				case "Vampire":
					draw_text(x, y, "Vampiro")
				break;
				case "Gremlin":
					draw_text(x, y, "Gremlin")
				break;
				case "Mage":
					draw_text(x, y, "Mago")
				break;
				case "Gargoyle":
					draw_text(x, y, "Gárgula")
				break;
				case "Bladedancer":
					draw_text(x, y, "Dança das Espadas")
				break;
				case "Djinn":
					draw_text(x, y, "Djinn")
				break;
				case "Golem":
					draw_text(x, y, "Golem")
				break;
				case "Titan":
					draw_text(x, y, "Titã")
				break;
				case "Slasher":
					draw_text(x, y, "Cortador")
				break;
				case "Shooter":
					draw_text(x, y, "Atirador")
				break;
				case "Wurm":
					draw_text(x, y, "Vorme")
				break;
				case "Stalker":
					draw_text(x, y, "Perseguidor")
				break;
				case "Mancer":
					draw_text(x, y, "Conjura")
				break;
				case "Dreadfang":
					draw_text(x, y, "Presas Pavorosas")
				break;
				case "Slitherfang":
					draw_text(x, y, "Presas Cobra")
				break;
			}
				
	}
}