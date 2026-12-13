// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scDeploymentVisual(name, player){
	switch (name)
	{
		//Empire
		case "Pikeman":
			if player.T1AUp == false { sprite_index = spPikemanIcon; }
			else { sprite_index = spPikemanIconU; }
			break;
		case "Archer":
			if player.T1BUp == false { sprite_index = spArcherIcon; }
			else { sprite_index = spArcherIconU; }
			break;
		case "Swordsman":
			if player.T1CUp == false { sprite_index = spSwordsmanIcon; }
			else { sprite_index = spSwordsmanIconU; }
			break;
		case "Cavalier":
			if player.T2AUp == false { sprite_index = spCavalierIcon; }
			else { sprite_index = spCavalierIconU; }
			break;
		case "Monk":
			if player.T2BUp == false { sprite_index = spMonkIcon; }
			else { sprite_index = spMonkIconU; }
			break;
		case "Griffin":
			if player.T3AUp == false { sprite_index = spGriffinIcon; }
			else { sprite_index = spGriffinIconU; }
			break;
		case "Paladin":
			sprite_index = spPaladinIcon;
			if player.T3BUp == false { sprite_index = spPaladinIcon; }
			else { sprite_index = spPaladinIconU; }
			break;
			
		//Clan
		case "Goblin":
			if player.T1AUp == false { sprite_index = spGoblinIcon; }
			else { sprite_index = spGoblinIconU; }
			break;
		case "Centaur":
			if player.T1BUp == false { sprite_index = spCentaurIcon; }
			else { sprite_index = spCentaurIconU; }
			break;
		case "Harpy":
			if player.T1CUp == false { sprite_index = spHarpyIcon; }
			else { sprite_index = spHarpyIconU; }
			break;
		case "Raider":
			if player.T2AUp == false { sprite_index = spWolfRiderIcon; }
			else { sprite_index = spWolfRiderIconU; }
			break;
		case "Shaman":
			if player.T2BUp == false { sprite_index = spShamanIcon; }
			else { sprite_index = spShamanIconU; }
			break;
		case "Ogre":
			if player.T3AUp == false { sprite_index = spOgreIcon; }
			else { sprite_index = spOgreIconU; }
			break;
		case "Troll":
			if player.T3BUp == false { sprite_index = spTrollIcon; }
			else { sprite_index = spTrollIconU; }
			break;
		
		//Inferno
		case "Imp":
			if player.T1AUp == false { sprite_index = spImpIcon; }
			else { sprite_index = spImpIconU; }
			break;
		case "Minion":
			if player.T1BUp == false { sprite_index = spMinionIcon; }
			else { sprite_index = spMinionIconU; }
			break;
		case "Darkhound":
			if player.T1CUp == false { sprite_index = spDarkhoundIcon; }
			else { sprite_index = spDarkhoundIconU; }
			break;
		case "Gog":
			if player.T2AUp == false { sprite_index = spGogIcon; }
			else { sprite_index = spGogIconU; }
			break;
		case "Fiend":
			if player.T2BUp == false { sprite_index = spFiendIcon; }
			else { sprite_index = spFiendIconU; }
			break;
		case "Daemon":
			if player.T3AUp == false { sprite_index = spDaemonIcon; }
			else { sprite_index = spDaemonIconU; }
			break;
		case "Ifrit":
			if player.T3BUp == false { sprite_index = spIfritIcon; }
			else { sprite_index = spIfritIconU; }
			break;
		
		//Necropolis
		case "Skeleton":
			if player.T1AUp == false { sprite_index = spSkeletonIcon; }
			else { sprite_index = spSkeletonIconU; }
			break;
		case "Zombie":
			if player.T1BUp == false { sprite_index = spZombieIcon; }
			else { sprite_index = spZombieIconU; }
			break;
		case "Spider":
			if player.T1CUp == false { sprite_index = spSpiderIcon; }
			else { sprite_index = spSpiderIconU; }
			break;
		case "Necromancer":
			if player.T2AUp == false { sprite_index = spNecromancerIcon; }
			else { sprite_index = spNecromancerIconU; }
			break;
		case "Ghost":
			if player.T2BUp == false { sprite_index = spGhostIcon; }
			else { sprite_index = spGhostIconU; }
			break;
		case "Darkrider":
			if player.T3AUp == false { sprite_index = spDeathKnightIcon; }
			else { sprite_index = spDeathKnightIconU; }
			break;
		case "Vampire":
			if player.T3BUp == false { sprite_index = spVampireIcon; }
			else { sprite_index = spVampireIconU; }
			break;
		
		//Faeland
		case "Pixie":
			if player.T1AUp == false { sprite_index = spPixieIcon; }
			else { sprite_index = spPixieIconU; }
			break;
		case "Stag":
			if player.T1BUp == false { sprite_index = spStagIcon; }
			else { sprite_index = spStagIconU; }
			break;
		case "Halfling":
			if player.T1CUp == false { sprite_index = spHalflingIcon; }
			else { sprite_index = spHalflingIconU; }
			break;
		case "Hunter":
			if player.T2AUp == false { sprite_index = spHunterIcon; }
			else { sprite_index = spHunterIconU; }
			break;
		case "Satyr":
			if player.T2BUp == false { sprite_index = spSatyrIcon; }
			else { sprite_index = spSatyrIconU; }
			break;
		case "Druid":
			if player.T3AUp == false { sprite_index = spDruidIcon; }
			else { sprite_index = spDruidIconU; }
			break;
		case "Treant":
			if player.T3BUp == false { sprite_index = spTreantIcon; }
			else { sprite_index = spTreantIconU; }
			break;
		
		//Mountain
		case "Miner":
			if player.T1AUp == false { sprite_index = spMinerIcon; }
			else { sprite_index = spMinerIconU; }
			break;
		case "Boltman":
			if player.T1BUp == false { sprite_index = spBoltmanIcon; }
			else { sprite_index = spBoltmanIconU; }
			break;
		case "Spearman":
			if player.T1CUp == false { sprite_index = spSpearmanIcon; }
			else { sprite_index = spSpearmanIconU; }
			break;
		case "Stagbane":
			if player.T2AUp == false { sprite_index = spStagSlayerIcon; }
			else { sprite_index = spStagSlayerIconU; }
			break;
		case "Wizard":
			if player.T2BUp == false { sprite_index = spWizardIcon; }
			else { sprite_index = spWizardIconU; }
			break;
		case "Bear Rider":
			if player.T3AUp == false { sprite_index = spBearRiderIcon; }
			else { sprite_index = spBearRiderIconU; }
			break;
		case "Yeti":
			if player.T3BUp == false { sprite_index = spYetiIcon; }
			else { sprite_index = spYetiIconU; }
			break;
		
		//Tower
		case "Gremlin":
			if player.T1AUp == false { sprite_index = spGremlinIcon; }
			else { sprite_index = spGremlinIconU; }
			break;
		case "Mage":
			if player.T1BUp == false { sprite_index = spMageIcon; }
			else { sprite_index = spMageIconU; }
			break;
		case "Gargoyle":
			if player.T1CUp == false { sprite_index = spGargoyleIcon; }
			else { sprite_index = spGargoyleIconU; }
			break;
		case "Bladedancer":
			if player.T2AUp == false { sprite_index = spRegalWarriorIcon; }
			else { sprite_index = spRegalWarriorIconU; }
			break;
		case "Djinn":
			if player.T2BUp == false { sprite_index = spDjinnIcon; }
			else { sprite_index = spDjinnIconU; }
			break;
		case "Golem":
			if player.T3AUp == false { sprite_index = spGolemIcon; }
			else { sprite_index = spGolemIconU; }
			break;
		case "Titan":
			if player.T3BUp == false { sprite_index = spTitanIcon; }
			else { sprite_index = spTitanIconU; }
			break;
		
		//Ziggurat
		case "Shooter":
			if player.T1AUp == false { sprite_index = spShooterIcon; }
			else { sprite_index = spShooterIconU; }
			break;
		case "Slasher":
			if player.T1BUp == false { sprite_index = spSlasherIcon; }
			else { sprite_index = spSlasherIconU; }
			break;
		case "Wurm":
			if player.T1CUp == false { sprite_index = spWurmIcon; }
			else { sprite_index = spWurmIconU; }
			break;
		case "Mancer":
			if player.T2AUp == false { sprite_index = spMancerIcon; }
			else { sprite_index = spMancerIconU; }
			break;
		case "Stalker":
			if player.T2BUp == false { sprite_index = spStalkerIcon; }
			else { sprite_index = spStalkerIconU; }
			break;
		case "Slitherfang":
			if player.T3AUp == false { sprite_index = spSlitherfangIcon; }
			else { sprite_index = spSlitherfangIconU; }
			break;
		case "Dreadfang":
			if player.T3BUp == false { sprite_index = spDreadfangIcon; }
			else { sprite_index = spDreadfangIconU; }
			break;
		
	}
}