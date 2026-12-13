/// Deploy the unit player has picked (deployingUnit) of the given tier onto this tile.
/// Call from a deployment tile. Replaces scP1Deploy and scP2Deploy, which were copies.
function scDeploy(player, deployTier){
	if player.selecting == false
	{
		sfx(snDeploy, 0);
		if deployTier == 1
		{
			//player.enUs += 1;
			player.enAv -= 1;
			player.T1Count++;
			switch (player.deployingUnit)
			{
				//Empire
				case "Pikeman":
					pikeman = instance_create_depth(x, y, 0, obPikeman);
					pikeman.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Archer":
					archer = instance_create_depth(x, y, 0, obArcher);
					archer.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Swordsman":
					swordsman = instance_create_depth(x, y, 0, obSwordsman);
					swordsman.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Clan
				case "Goblin":
					goblin = instance_create_depth(x, y, 0, obGoblin);
					goblin.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Centaur":
					centaur = instance_create_depth(x, y, 0, obCentaur);
					centaur.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Harpy":
					harpy = instance_create_depth(x, y, 0, obHarpy);
					harpy.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Inferno
				case "Imp":
					imp = instance_create_depth(x, y, 0, obImp);
					imp.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Darkhound":
					darkhound = instance_create_depth(x, y, 0, obDarkhound);
					darkhound.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Minion":
					minion = instance_create_depth(x, y, 0, obMinion);
					minion.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Necropolis
				case "Skeleton":
					skeleton = instance_create_depth(x, y, 0, obSkeleton);
					skeleton.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Zombie":
					zombie = instance_create_depth(x, y, 0, obZombie);
					zombie.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Spider":
					spider = instance_create_depth(x, y, 0, obSpider);
					spider.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Faeland
				case "Pixie":
					pixie = instance_create_depth(x, y, 0, obPixie);
					pixie.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Halfling":
					halfling = instance_create_depth(x, y, 0, obHalfling);
					halfling.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Stag":
					stag = instance_create_depth(x, y, 0, obStag);
					stag.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Tower
				case "Mage":
					mage = instance_create_depth(x, y, 0, obMage);
					mage.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Gargoyle":
					gargoyle = instance_create_depth(x, y, 0, obGargoyle);
					gargoyle.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Gremlin":
					gremlin = instance_create_depth(x, y, 0, obGremlin);
					gremlin.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Mountain
				case "Miner":
					miner = instance_create_depth(x, y, 0, obMiner);
					miner.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Boltman":
					boltman = instance_create_depth(x, y, 0, obBoltman);
					boltman.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Spearman":
					spearman = instance_create_depth(x, y, 0, obSpearman);
					spearman.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Ziggurat
				case "Shooter":
					shooter = instance_create_depth(x, y, 0, obShooter);
					shooter.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Slasher":
					slasher = instance_create_depth(x, y, 0, obSlasher);
					slasher.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Wurm":
					wurm = instance_create_depth(x, y, 0, obWurm);
					wurm.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
			}
		}
	
		if deployTier == 2
		{
			//player.enUs += 2;
			player.enAv -= 3;
			player.T2Count++;
			switch (player.deployingUnit)
			{
				//Empire
				case "Cavalier":
					cavalier = instance_create_depth(x, y, 0, obCavalier);
					cavalier.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Monk":
					monk = instance_create_depth(x, y, 0, obMonk);
					monk.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Clan
				case "Raider":
					wolfrider = instance_create_depth(x, y, 0, obRaider);
					wolfrider.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Shaman":
					shaman = instance_create_depth(x, y, 0, obShaman);
					shaman.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Inferno
				case "Fiend":
					fiend = instance_create_depth(x, y, 0, obFiend);
					fiend.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Gog":
					gog = instance_create_depth(x, y, 0, obGog);
					gog.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Necropolis
				case "Necromancer":
					necromancer = instance_create_depth(x, y, 0, obNecromancer);
					necromancer.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Ghost":
					ghost = instance_create_depth(x, y, 0, obGhost);
					ghost.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Faeland
				case "Hunter":
					hunter = instance_create_depth(x, y, 0, obHunter);
					hunter.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Satyr":
					satyr = instance_create_depth(x, y, 0, obSatyr);
					satyr.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Tower
				case "Bladedancer":
					regalwarrior = instance_create_depth(x, y, 0, obBladedancer);
					regalwarrior.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Djinn":
					djinn = instance_create_depth(x, y, 0, obDjinn);
					djinn.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Mountain
				case "Wizard":
					wizard = instance_create_depth(x, y, 0, obWizard);
					wizard.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Stagbane":
					stagslayer = instance_create_depth(x, y, 0, obStagbane);
					stagslayer.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Ziggurat
				case "Mancer":
					mancer = instance_create_depth(x, y, 0, obMancer);
					mancer.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Stalker":
					stalker = instance_create_depth(x, y, 0, obStalker);
					stalker.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
			}
		}
	
		if deployTier == 3
		{
			//player.enUs += 3;
			player.enAv -= 5;
			player.T3Count++;
			switch (player.deployingUnit)
			{
				//Empire
				case "Griffin":
					griffin = instance_create_depth(x, y, 0, obGriffin);
					griffin.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Paladin":
					paladin = instance_create_depth(x, y, 0, obPaladin);
					paladin.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Clan
				case "Ogre":
					ogre = instance_create_depth(x, y, 0, obOgre);
					ogre.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Troll":
					troll = instance_create_depth(x, y, 0, obTroll);
					troll.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Inferno
				case "Daemon":
					daemon = instance_create_depth(x, y, 0, obDaemon);
					daemon.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Ifrit":
					ifrit = instance_create_depth(x, y, 0, obIfrit);
					ifrit.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Necropolis
				case "Darkrider":
					deathknight = instance_create_depth(x, y, 0, obDarkrider);
					deathknight.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Vampire":
					vampire = instance_create_depth(x, y, 0, obVampire);
					vampire.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Faeland
				case "Druid":
					druid = instance_create_depth(x, y, 0, obDruid);
					druid.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Treant":
					treant = instance_create_depth(x, y, 0, obTreant);
					treant.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Tower
				case "Golem":
					golem = instance_create_depth(x, y, 0, obGolem);
					golem.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Titan":
					titan = instance_create_depth(x, y, 0, obTitan);
					titan.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Mountain
				case "Bear Rider":
					bearrider = instance_create_depth(x, y, 0, obBearRider);
					bearrider.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Yeti":
					yeti = instance_create_depth(x, y, 0, obYeti);
					yeti.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				//Ziggurat
				case "Dreadfang":
					dreadfang = instance_create_depth(x, y, 0, obDreadfang);
					dreadfang.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
				case "Slitherfang":
					slitherfang = instance_create_depth(x, y, 0, obSlitherfang);
					slitherfang.pController = player;
					obGameMaster.deployment = false;
					obGameMaster.deployTier = 0;
					player.deployingUnit = "none";
					break;
			}
		}
	}		
}