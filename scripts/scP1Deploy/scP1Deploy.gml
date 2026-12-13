// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scP1Deploy(deployTier){
	if obPlayer1.selecting == false
	{
		if obGameMaster.sfxVol > 0 { audio_play_sound_on(global.SfxEmitter, snDeploy, false, 0); }
		if deployTier == 1
		{
			//obPlayer1.enUs += 1;
			obPlayer1.enAv -= 1;
			obPlayer1.T1Count++;
			switch (obPlayer1.deployingUnit)
			{
				//Empire
				case "Pikeman":
					pikeman = instance_create_depth(x, y, 0, obPikeman);
					pikeman.pController = obPlayer1;
					obGameMaster.deployment = false;
					obPlayer1.deployingUnit = "none";
					break;
				case "Archer":
					archer = instance_create_depth(x, y, 0, obArcher);
					archer.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Swordsman":
					swordsman = instance_create_depth(x, y, 0, obSwordsman);
					swordsman.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Clan
				case "Goblin":
					goblin = instance_create_depth(x, y, 0, obGoblin);
					goblin.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Centaur":
					centaur = instance_create_depth(x, y, 0, obCentaur);
					centaur.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Harpy":
					harpy = instance_create_depth(x, y, 0, obHarpy);
					harpy.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Inferno
				case "Imp":
					imp = instance_create_depth(x, y, 0, obImp);
					imp.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Darkhound":
					darkhound = instance_create_depth(x, y, 0, obDarkhound);
					darkhound.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Minion":
					minion = instance_create_depth(x, y, 0, obMinion);
					minion.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Necropolis
				case "Skeleton":
					skeleton = instance_create_depth(x, y, 0, obSkeleton);
					skeleton.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Zombie":
					zombie = instance_create_depth(x, y, 0, obZombie);
					zombie.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Spider":
					spider = instance_create_depth(x, y, 0, obSpider);
					spider.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Faeland
				case "Pixie":
					pixie = instance_create_depth(x, y, 0, obPixie);
					pixie.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Halfling":
					halfling = instance_create_depth(x, y, 0, obHalfling);
					halfling.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Stag":
					stag = instance_create_depth(x, y, 0, obStag);
					stag.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Tower
				case "Mage":
					mage = instance_create_depth(x, y, 0, obMage);
					mage.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Gargoyle":
					gargoyle = instance_create_depth(x, y, 0, obGargoyle);
					gargoyle.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Gremlin":
					gremlin = instance_create_depth(x, y, 0, obGremlin);
					gremlin.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Mountain
				case "Miner":
					miner = instance_create_depth(x, y, 0, obMiner);
					miner.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Boltman":
					boltman = instance_create_depth(x, y, 0, obBoltman);
					boltman.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Spearman":
					spearman = instance_create_depth(x, y, 0, obSpearman);
					spearman.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Ziggurat
				case "Shooter":
					shooter = instance_create_depth(x, y, 0, obShooter);
					shooter.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Slasher":
					slasher = instance_create_depth(x, y, 0, obSlasher);
					slasher.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Wurm":
					wurm = instance_create_depth(x, y, 0, obWurm);
					wurm.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
			}
		}
	
		if deployTier == 2
		{
			//obPlayer1.enUs += 2;
			obPlayer1.enAv -= 3;
			obPlayer1.T2Count++;
			switch (obPlayer1.deployingUnit)
			{
				//Empire
				case "Cavalier":
					cavalier = instance_create_depth(x, y, 0, obCavalier);
					cavalier.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Monk":
					monk = instance_create_depth(x, y, 0, obMonk);
					monk.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Clan
				case "Raider":
					wolfrider = instance_create_depth(x, y, 0, obRaider);
					wolfrider.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Shaman":
					shaman = instance_create_depth(x, y, 0, obShaman);
					shaman.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Inferno
				case "Fiend":
					fiend = instance_create_depth(x, y, 0, obFiend);
					fiend.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Gog":
					gog = instance_create_depth(x, y, 0, obGog);
					gog.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Necropolis
				case "Necromancer":
					necromancer = instance_create_depth(x, y, 0, obNecromancer);
					necromancer.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Ghost":
					ghost = instance_create_depth(x, y, 0, obGhost);
					ghost.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Faeland
				case "Hunter":
					hunter = instance_create_depth(x, y, 0, obHunter);
					hunter.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Satyr":
					satyr = instance_create_depth(x, y, 0, obSatyr);
					satyr.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Tower
				case "Bladedancer":
					regalwarrior = instance_create_depth(x, y, 0, obBladedancer);
					regalwarrior.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Djinn":
					djinn = instance_create_depth(x, y, 0, obDjinn);
					djinn.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Mountain
				case "Wizard":
					wizard = instance_create_depth(x, y, 0, obWizard);
					wizard.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Stagbane":
					stagslayer = instance_create_depth(x, y, 0, obStagbane);
					stagslayer.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Ziggurat
				case "Mancer":
					mancer = instance_create_depth(x, y, 0, obMancer);
					mancer.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Stalker":
					stalker = instance_create_depth(x, y, 0, obStalker);
					stalker.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
			}
		}
	
		if deployTier == 3
		{
			//obPlayer1.enUs += 3;
			obPlayer1.enAv -= 5;
			obPlayer1.T3Count++;
			switch (obPlayer1.deployingUnit)
			{
				//Empire
				case "Griffin":
					griffin = instance_create_depth(x, y, 0, obGriffin);
					griffin.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Paladin":
					paladin = instance_create_depth(x, y, 0, obPaladin);
					paladin.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Clan
				case "Ogre":
					ogre = instance_create_depth(x, y, 0, obOgre);
					ogre.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Troll":
					troll = instance_create_depth(x, y, 0, obTroll);
					troll.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Inferno
				case "Daemon":
					daemon = instance_create_depth(x, y, 0, obDaemon);
					daemon.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Ifrit":
					ifrit = instance_create_depth(x, y, 0, obIfrit);
					ifrit.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Necropolis
				case "Darkrider":
					deathknight = instance_create_depth(x, y, 0, obDarkrider);
					deathknight.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Vampire":
					vampire = instance_create_depth(x, y, 0, obVampire);
					vampire.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Faeland
				case "Druid":
					druid = instance_create_depth(x, y, 0, obDruid);
					druid.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Treant":
					treant = instance_create_depth(x, y, 0, obTreant);
					treant.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Tower
				case "Golem":
					golem = instance_create_depth(x, y, 0, obGolem);
					golem.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Titan":
					titan = instance_create_depth(x, y, 0, obTitan);
					titan.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Mountain
				case "Bear Rider":
					bearrider = instance_create_depth(x, y, 0, obBearRider);
					bearrider.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Yeti":
					yeti = instance_create_depth(x, y, 0, obYeti);
					yeti.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				//Ziggurat
				case "Dreadfang":
					dreadfang = instance_create_depth(x, y, 0, obDreadfang);
					dreadfang.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
				case "Slitherfang":
					slitherfang = instance_create_depth(x, y, 0, obSlitherfang);
					slitherfang.pController = obPlayer1;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					obPlayer1.deployingUnit = "none";
					break;
			}
		}
	}	
}