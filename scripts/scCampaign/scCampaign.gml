/// Campaign levels as data, played by a campaign director.
///
/// A level listed in scCampaignLevel() is run the new way:
///  - Its enemy units are ordinary units (obGoblin, obCentaur...) owned by Player 2,
///    either placed in the room or spawned by a building. Each has a behaviour:
///      "path":  walk a named path of hexes, hitting anything in reach on the way;
///               at the end it keeps hitting what it reaches (usually your base)
///      "guard": stay put and hit anything in reach
///      "hold":  like guard, but never called away (H5's Voranthos)
///      "hunt":  go after your weakest, most isolated unit (the vs AI bot's moves)
///      "pair":  wait at the building for a partner, then split down the pairLanes
///      "wave":  wait at the building (with a path) until a "hunt" unit spawns to
///               lead it, or waveWait turns pass, then walk the path
///      "raid":  walk a path, but turn aside for a soft target within 2 hexes
///               (a ranged unit, a wounded unit, or your base when unguarded)
///      "leash": hit anything within leashRadius of its post (or of its watch hex,
///               within its own radius), then go back to its post; a badly hurt
///               one steps back to a healer
///      "sortie": hold its post (H7's Vigil Knight on Arcdual's choke), but step
///               out to hit a foe within 2 hexes of it and come straight back in
///               the same turn (it needs its 2nd move to get back; with only one
///               it goes out only for a likely kill, or when no foe could walk
///               onto the post before it returns)
///      "ambush": sit still (in the fog) until one of your units comes within its
///               radius (2), then strike and hunt
///      "idle":  never move or attack (it still strikes back): tutorial lessons
///      "script": play a list of orders by enemy turn, then idle (tutorial lessons):
///               script: [[turn, { move: [c, r] }], [turn, { attack: "Swordsman", rolls: [2, 1] }]]
///               (rolls: forced results for the next scRoll calls, see scRollForce)
///  - A unit entry can add watch: [c, r], radius: n (for "leash" and "ambush"),
///    stay: true (a "support" healer that never follows the push out), tend: n
///    (it only heals friends within n hexes of its post) and
///    huntOnSight: true (turns "hunt" as soon as the priority unit is seen).
///  - priority: a unit name (Ryelius) every enemy hits first and hunters go for.
///  - bodyguards: { leader, unit, radius, max }: when one of your units comes within
///    radius hexes of the leader, the missing units appear in front of it and hold (H8's Pit Brutes).
///  - commanderTurn: the first turn you can name a Commander (25 if not set).
///  - huts: [[c, r], ...] and hutObject: buildings the level puts on those hexes at the
///    start (H9's demon huts); hutWaves: true makes the one on hutWaveFrom send hutWaveSize demons a wave (scCampaignHutWave).
///  - A unit entry can add up: true (it starts upgraded, see scCampaignUpgrade).
///  - A unit entry can add block: [[c, r], ...]: while a defend building is threatened it
///    moves to the first free hex of the list (H2's Raider, in front of the buildings) and
///    holds it (scCampaignBlock); otherwise it plays its behaviour.
///  - villages: [[c, r, sprite], ...] and villageObject (H1): your buildings, placed at the
///    start. The enemy hits any it can reach before anything else ("villageAttack"), and
///    paths that end next to one find a free hex next to the nearest one standing.
///  - remove: [[c, r], ...]: room-placed enemy units left out (per difficulty, H4).
///  - emerge: { unit, at, near, radius, who }: a unit that appears once when who comes near (scCampaignEmerge).
///  - squad: true: no base, no deploying; you lose when your last unit dies (scCampaignWipeCheck).
///  - A spawn option may name its building as a 6th entry ([type, c, r, how, "", obX]): it
///    only comes while that building stands (H2's camp and barracks, with no spawner).
///  - easy: { ... } / hard: { ... }: keys that replace the level's own on Easy / Hard
///    (obGameMaster.campLevel, picked on the mission select); Normal is the level as written.
///  - sentry: { post: [c, r], lanes: [...] } (H1): a unit (entry sentry: true) holds the post;
///    a spawn with path "sentry" takes over and the one it relieves marches down a lane.
///  - The difficulty (obGameMaster.campLevel) also sets how well the enemy plays: score
///    noise, caution and the attack bar (scCampaignNoise, scCampaignCaution, scCampaignAttackBar).
///  - rock: [c, r], rockLaunch, rockEvery (H10): an Ifrit (unit entry rock: true) holds the
///    rock; a wave's Ifrit takes its place and the one it relieves raids along "back".
///    hutWaveKind: "base" plays scCampaignBaseWave, which places waves on hutWaveHexes.
///  - siegeHex/siegeRadius: while one of your units is that close to the hex, new
///    ground spawns defend it ("leash" on the hex) instead of doing their job.
///      "support": a healer that follows the push one hex behind and heals
///  - Buildings listed in defend (every instance of each object) call nearby waiting units to whoever hits them,
///    and when your units come near one, free units next to it fill the empty
///    hexes around it so there is nowhere to hit it from.
///  - On the enemy turn the director plays them one action at a time through
///    scCommand, the same commands (and rules) a player uses, then ends the turn.
///    It reuses the vs AI bot's attack and move scoring (see scAI).
///  - Buildings spawn units from a cycle each enemy turn while they stand.
///    A spawn hex that is taken moves the spawn to a free hex nearby, and units
///    waiting at the building step off spawn hexes at the end of the enemy turn.
/// Hexes are [column, row] (see scHex), so moving a tile in the room editor
/// doesn't break anything. Every campaign level must be listed here: the director
/// is what ends the enemy turn.

/// The current room's level data, or undefined if it isn't a data level.
function scCampaignLevel()
{
	static _levels = undefined;
	if is_undefined(_levels)
	{
		_levels = {};
		//H1, Orcs in the Hills: destroy the Orcish Outpost (obOrcCampH1)
		//H1's squad: [type, col, row]
		var _h1Squad = [
			["Pikeman", 10, 6], ["Pikeman", 9, 5],
			["Swordsman", 9, 6], ["Swordsman", 9, 7],
			["Archer", 8, 6], ["Archer", 8, 7]
		];
		//H1's spawn options (one orc, the first free hex of each list)
		//(a new Goblin takes over the outpost's watch at (17, 6); the old one marches)
		var _h1Gob = [["Goblin", 18, 5, "sentry"], ["Goblin", 16, 5, "sentry"]];
		var _h1Har = [["Harpy", 18, 5, ["harpyN", "harpyS", "harpyMid"]], ["Harpy", 16, 5, ["harpyN", "harpyS", "harpyMid"]]];
		_levels[$ "rmLevelH1"] = {
			//A squad level: no base, no energy, no deploying. Six plain T1s guard two
			//villages in the far west (lose both, or the whole squad, and you lose) and
			//must burn the outpost at (17, 5). The only ground ways west: the forest at
			//(15, 6) or the pass at (15, 8), then the hills at (11, 6)/(11, 7). Only
			//(8, 5), (8, 6) and (8, 7) touch the villages.
			squad: true,
			villages: [[7, 6, spEmpireT1], [7, 7, spEmpireT2]],
			villageObject: obVillageH1,
			//Your squad at the start: [type, col, row]
			garrison: _h1Squad,
			//Paths end next to the villages (taken: the free hex next to the nearest one
			//standing, see scCampaignTownGoal)
			paths: {
				laneN: [[16, 5], [15, 6], [14, 6], [12, 6], [11, 6], [9, 6], [8, 6]],
				laneS: [[17, 6], [17, 7], [16, 7], [15, 8], [14, 7], [12, 7], [11, 7], [9, 7], [8, 7]],
				//Harpies fly: around the north edge, around the south edge, or straight
				//over the mountains between the lanes
				harpyN: [[15, 5], [14, 4], [13, 4], [12, 4], [10, 5], [8, 5]],
				harpyS: [[17, 8], [16, 8], [15, 9], [14, 8], [13, 9], [12, 8], [11, 8], [10, 7], [8, 7]],
				harpyMid: [[16, 6], [15, 7], [14, 7], [13, 7], [12, 7], [11, 7], [9, 7], [8, 6]],
				ridge: [[12, 5], [11, 6], [9, 6], [8, 6]]
			},
			//Close in on the outpost and the orcs around it plug the gaps next to it
			defend: [obOrcCampH1],
			defendRadius: 3,
			//A Goblin keeps watch at the outpost's front door (17, 6), leaving (18, 5) and
			//(16, 5) free for spawns. Each new Goblin takes over, and the old one marches.
			sentry: { post: [17, 6], lanes: ["laneN", "laneS"] },
			//Placed by the level at the start (as well as the room's Goblin and Centaur):
			//two Harpies already on the wing and the first watch Goblin
			foes: [["Harpy", 16, 4], ["Harpy", 17, 8], ["Goblin", 17, 6]],
			//Units placed at the start: which hex, and what they do
			units: [
				{ at: [13, 5], behaviour: "path", path: "ridge" }, //cheeky: straight at your villages
				{ at: [18, 6], behaviour: "guard" }, //the Centaur holds the south pass (any unit not listed guards)
				{ at: [16, 4], behaviour: "path", path: "harpyN" }, //over the north edge
				{ at: [17, 8], behaviour: "path", path: "harpyS" }, //around the south edge
				{ at: [17, 6], behaviour: "hold", sentry: true } //the watch
			],
			//Each enemy turn the outpost spawns, going through the list of turns in
			//order. A turn is a list of units; each unit is a list of options
			//[type, column, row, path], and the first option whose hex is free is used
			//(all taken: the nearest free hex within 2, with the first option's orders).
			//A 5th entry "up" spawns it upgraded (see scCampaignUpgrade).
			//In place of a path, "guard", "hunt" or "pair" gives the unit that behaviour,
			//and a list of paths picks one of them at random.
			spawner: obOrcCampH1,
			//One orc every 2nd enemy turn (your squad never grows): a Goblin (the new watch),
			//then a Harpy, and round again. The outpost burns, the spawns stop.
			spawns: [
				[], [ _h1Gob ], [], [ _h1Har ]
			],
			//Easy: two more Pikemen in the squad. Hard: a Swordsman and an Archer fewer.
			//The orcs are the same on every difficulty.
			easy: { garrison: array_concat(_h1Squad, [["Pikeman", 10, 5], ["Pikeman", 9, 8]]) },
			hard: { garrison: [["Pikeman", 10, 6], ["Pikeman", 9, 5], ["Swordsman", 9, 6], ["Archer", 8, 6]] }
		};
		//H2, the Orc War Camp: destroy the camp (obOrcCampH2) and the barracks
		//H2's squad: [type, col, row] (Normal: the H1 six, a Monk and a Cavalier)
		var _h2T1 = [
			["Pikeman", 10, 6], ["Pikeman", 10, 7],
			["Swordsman", 9, 7], ["Swordsman", 9, 8],
			["Archer", 8, 7], ["Archer", 8, 6]
		];
		//H2's spawn options: [type, col, row, how, "", building]; a unit whose building
		//has burned doesn't come (the camp's hexes, then the barracks')
		var _h2Camp = [[16, 5], [18, 5], [16, 6], [18, 6]];
		var _h2Barr = [[16, 7], [18, 7], [17, 8], [16, 6], [18, 6]];
		var _h2From = function(_type, _hexes, _bld)
		{
			var _o = [];
			for (var i = 0; i < array_length(_hexes); i++) { array_push(_o, [_type, _hexes[i][0], _hexes[i][1], "hunt", "", _bld]); }
			return [_o];
		};
		_levels[$ "rmLevelH2"] = {
			//A squad level: no base, no energy, no deploying. Burn the camp (17, 6) and the
			//barracks (17, 7); lose the whole squad and you lose. The only ground ways
			//east: the forest at (14, 5) or at (14, 7).
			squad: true,
			paths: {}, //none: every orc here guards, ambushes or hunts
			garrison: array_concat(_h2T1, [["Monk", 10, 5], ["Cavalier", 8, 8]]),
			//The hill Goblins wait in ambush until you come within 3; the Raider hits
			//anything near the buildings (no Shaman: Koji took it out). The Centaurs hold their
			//posts (not listed: guard).
			//On Normal and Hard the Raider steps in front of the buildings when you close in
			//((16, 6) touches both), Easy keeps it on its leash.
			units: [
				{ at: [13, 4], behaviour: "ambush", radius: 3 },
				{ at: [13, 9], behaviour: "ambush", radius: 3 },
				{ at: [16, 5], behaviour: "leash", block: [[16, 6], [16, 7], [16, 5]] }
			],
			leashRadius: 3,
			//Close in on a building and the orcs around it plug the gaps next to it
			defend: [obOrcCampH2, obOrcBarracksH2],
			defendRadius: 3,
			//Each building sends its own orcs, who hunt your squad (no spawner: one
			//building burning doesn't stop the other's). 16 enemy turns, cycled: one orc every
			//2nd turn, the barracks and the camp taking turns (barracks: Goblin, Goblin,
			//Goblin, Raider; camp: Goblin, Harpy).
			spawns: [
				[], _h2From("Goblin", _h2Barr, obOrcBarracksH2), [], _h2From("Goblin", _h2Camp, obOrcCampH2),
				[], _h2From("Goblin", _h2Barr, obOrcBarracksH2), [], _h2From("Harpy", _h2Camp, obOrcCampH2),
				[], _h2From("Goblin", _h2Barr, obOrcBarracksH2), [], _h2From("Goblin", _h2Camp, obOrcCampH2),
				[], _h2From("Raider", _h2Barr, obOrcBarracksH2), [], _h2From("Harpy", _h2Camp, obOrcCampH2)
			],
			//Easy: a second Monk. Hard: no Cavalier. The orcs are the same on every difficulty.
			easy: {
				garrison: array_concat(_h2T1, [["Monk", 10, 5], ["Monk", 8, 8], ["Cavalier", 7, 7]]),
				units: [
					{ at: [13, 4], behaviour: "ambush", radius: 3 },
					{ at: [13, 9], behaviour: "ambush", radius: 3 },
					{ at: [16, 5], behaviour: "leash" }
				]
			},
			hard: { garrison: array_concat(_h2T1, [["Monk", 10, 5]]) }
		};
		//H3, the Orc Stronghold: destroy the stronghold (obOrcStrongholdH3)
		//H3's squad: [type, col, row] (Normal: the starter six, 2 Monks, a Cavalier, a
		//Paladin and a Griffin)
		var _h3Core = [
			["Pikeman", 11, 7], ["Pikeman", 11, 8],
			["Swordsman", 10, 7], ["Swordsman", 9, 8],
			["Archer", 9, 7], ["Archer", 8, 7],
			["Monk", 10, 6], ["Monk", 9, 6], ["Cavalier", 8, 6], ["Paladin", 11, 6]
		];
		//The stronghold's units: (19, 8) first, else the nearest free hex
		var _h3Gob = [["Goblin", 19, 8, "hunt"], ["Goblin", 18, 8, "hunt"], ["Goblin", 18, 7, "hunt"]];
		var _h3Har = [["Harpy", 19, 8, "hunt"], ["Harpy", 18, 8, "hunt"], ["Harpy", 18, 7, "hunt"]];
		_levels[$ "rmLevelH3"] = {
			//A squad level: no base, no energy, no deploying. Raze the stronghold at
			//(19, 9); lose the whole squad and you lose. One way in on foot: the hills hex
			//at (15, 7). The mud and bog along the top is a dead end, except for flyers.
			squad: true,
			paths: {}, //none: every orc here holds, guards or hunts
			garrison: array_concat(_h3Core, [["Griffin", 9, 9]]),
			//The Troll and Ogre step onto the inner side of the gate when you close in and
			//hold it; the Shaman keeps them healed; the inner Raider hits whatever gets
			//near; the north Raider hunts your squad from the start. The Centaurs hold
			//their posts (not listed: guard).
			units: [
				{ at: [14, 4], behaviour: "hunt" }, //cheeky: straight at you
				{ at: [17, 8], behaviour: "leash", watch: [15, 7], radius: 1, block: [[16, 7], [16, 6]] }, //Troll
				{ at: [18, 7], behaviour: "leash", watch: [15, 7], radius: 1, block: [[16, 6], [16, 7]] }, //Ogre
				{ at: [17, 7], behaviour: "leash", radius: 2 }, //inner Raider
				{ at: [18, 8], behaviour: "support", stay: true }
			],
			//Hit the stronghold, or come near the gate, and waiting orcs come for you
			defend: [obOrcStrongholdH3],
			defendHexes: [{ at: [15, 7], radius: 2 }],
			defendRadius: 4,
			//While you're at the gate, new ground spawns hold it instead of marching out
			siegeHex: [15, 7],
			siegeRadius: 2,
			spawner: obOrcStrongholdH3,
			//A Goblin or a Harpy every 4th enemy turn (8 turns, cycled), hunting your squad
			spawns: [
				[], [], [], [ _h3Gob ],
				[], [], [], [ _h3Har ]
			],
			//Easy: another Paladin and Cavalier, and the Troll and Ogre just guard the gate
			//(no blocking). Hard: no Griffin. The orcs are the same on every difficulty.
			easy: {
				garrison: array_concat(_h3Core, [["Griffin", 9, 9], ["Paladin", 8, 8], ["Cavalier", 7, 7]]),
				units: [
					{ at: [14, 4], behaviour: "hunt" },
					{ at: [17, 8], behaviour: "leash", watch: [15, 7], radius: 1 },
					{ at: [18, 7], behaviour: "leash", watch: [15, 7], radius: 1 },
					{ at: [17, 7], behaviour: "leash", radius: 2 },
					{ at: [18, 8], behaviour: "support", stay: true }
				]
			},
			hard: { garrison: _h3Core }
		};
		//H4, Treacherous Territory: get Ryelius to the destination (obDestinationH4)
		//alive. A small squad, no spawns: only the lizardmen already in the swamp.
		_levels[$ "rmLevelH4"] = {
			//A squad level: no base, no energy, no deploying. Ryelius starts at (7, 6) with
			//his escort on the tiles in front of him; he wins by standing next to the
			//destination at (17, 8) with a move left. Lose him (or the whole squad) and you lose.
			squad: true,
			paths: {}, //none: every lizardman here hunts, holds, guards or ambushes
			garrison: [
				["Paladin", 8, 5], ["Paladin", 8, 6],
				["Cavalier", 9, 5], ["Cavalier", 9, 6, { up: true }], ["Cavalier", 9, 7]
			],
			//Kill Ryelius. Wurms ambush from the water and rocks, Shooters hold the
			//swamp, the Dreadfangs and Mancers hold the destination, the Stalker and
			//Slitherfang go for Ryelius, and the Slashers hunt him.
			priority: "Ryelius",
			units: [
				{ at: [13, 5], behaviour: "hunt" }, //Slashers
				{ at: [13, 7], behaviour: "hunt" },
				{ at: [11, 8], behaviour: "hunt" },
				{ at: [16, 6], behaviour: "hunt" },
				{ at: [15, 5], behaviour: "leash", radius: 2, huntOnSight: true }, //Stalker
				{ at: [18, 4], behaviour: "leash", watch: [17, 8], radius: 3 }, //Slitherfang
				{ at: [16, 7], behaviour: "leash", watch: [17, 8], radius: 2 }, //Dreadfang
				{ at: [17, 7], behaviour: "leash", watch: [17, 8], radius: 2 }, //Dreadfang
				{ at: [16, 8], behaviour: "support", stay: true }, //Mancer
				{ at: [18, 7], behaviour: "support", stay: true }, //Mancer
				{ at: [12, 4], behaviour: "ambush" }, //Wurms
				{ at: [13, 4], behaviour: "ambush" },
				{ at: [13, 6], behaviour: "ambush" },
				{ at: [15, 8], behaviour: "ambush" },
				{ at: [16, 5], behaviour: "ambush" },
				{ at: [18, 6], behaviour: "ambush" }
			], //(the Shooters aren't listed: they guard)
			spawns: [], //none (Koji)
			//Hard is the room's full lineup. Normal leaves out a Dreadfang and a Mancer; Easy
			//also the other Mancer and every Wurm (and has no Mega Wurm).
			remove: [[17, 7], [18, 7]],
			//Normal and Hard: the Mega Wurm bursts out of the water at (16, 5) when Ryelius
			//comes within 3 of the destination, and hunts him
			emerge: { unit: "MegaWurm", at: [16, 5], near: [17, 8], radius: 3, who: "Ryelius" },
			hard: { remove: [] },
			easy: {
				remove: [[17, 7], [18, 7], [16, 8], [12, 4], [13, 4], [13, 6], [15, 8], [16, 5], [18, 6]],
				emerge: { unit: "MegaWurm", at: [16, 5], near: [17, 8], radius: -1, who: "Ryelius" } //(never)
			}
		};
		//H5, Voranthos: kill Voranthos (Ryelius must survive). Every undead under his
		//command has Undying; he waits in the north-east corner, walled in by his guard.
		_levels[$ "rmLevelH5"] = {
			//A squad level: no base, no energy, no deploying, no waves. Ryelius starts at
			//(8, 6) with his squad around him; kill Voranthos to win. Lose Ryelius (or the
			//whole squad) and you lose.
			squad: true,
			paths: {}, //none: every undead here holds, guards, leashes or ambushes
			//The rest of the squad: [type, col, row, { up }]
			garrison: [
				["Paladin", 9, 6, { up: true }], ["Paladin", 9, 7],
				["Cavalier", 9, 5, { up: true }], ["Cavalier", 9, 8],
				["Archer", 8, 5, { up: true }], ["Archer", 8, 7, { up: true }],
				["Monk", 7, 6, { up: true }]
			],
			//Pickets on the march (in place of waves): Skeletons and Zombies on the hills
			//and in the forest belt, a Revenant and a Ghoul behind them
			foes: [
				["Skeleton", 12, 5], ["Zombie", 13, 6], ["Skeleton", 15, 6], ["Zombie", 16, 7],
				["Revenant", 14, 6], ["Ghoul", 15, 8]
			],
			//Only two ground hexes touch Voranthos (the mountains cover the rest):
			//Necromongers stand on them and heal, Vigil Knights in front of them and
			//the Banshees on the mountains hit what comes close, then step back.
			units: [
				{ at: [18, 4], behaviour: "hold" }, //Voranthos never leaves his corner
				{ at: [17, 4], behaviour: "support", stay: true, tend: 2 }, //Necromonger
				{ at: [19, 5], behaviour: "support", stay: true, tend: 2 }, //Necromonger
				//Vigil Knights: once you come at Voranthos they step back into the only
				//hex that leads to each Necromonger, (16, 4) north and (19, 6) south
				{ at: [16, 4], behaviour: "leash", radius: 2, block: [[16, 4]] },
				{ at: [19, 6], behaviour: "leash", radius: 2, block: [[19, 6]] },
				{ at: [17, 5], behaviour: "leash", radius: 2 }, //Banshee
				{ at: [18, 5], behaviour: "leash", radius: 2 }, //Banshee
				{ at: [12, 5], behaviour: "ambush", radius: 3 }, //pickets
				{ at: [13, 6], behaviour: "ambush", radius: 3 },
				{ at: [15, 6], behaviour: "ambush", radius: 3 },
				{ at: [16, 7], behaviour: "ambush", radius: 3 },
				{ at: [14, 6], behaviour: "ambush", radius: 3 },
				{ at: [15, 8], behaviour: "ambush", radius: 3 }
			],
			undying: true, //every enemy unit has Undying...
			undyingExcept: ["Voranthos"], //...but him
			priority: "Ryelius",
			//Come at Voranthos and his guard closes up around him
			defend: [obVoranthos],
			defendRadius: 3,
			spawns: [] //no waves (Koji: pickets instead)
		};
		//H7, Elite Task Force: a fixed squad led by Ryelius (no base, no deploying)
		//goes after Arcdual, the leader of the Undead army (a Commander). Kill him to
		//win; lose Ryelius and you lose. Ryelius and Arcdual are placed in the room.
		//Only (18, 8) and (19, 8) touch Arcdual's corner at (19, 9): his guard holds them.
		_levels[$ "rmLevelH7"] = {
			//Ryelius is at (8, 6). The rest of the squad: [type, col, row, { up }]
			garrison: [
				["Monk", 7, 7, { up: true }],
				["Monk", 9, 6],
				["Paladin", 9, 7],
				["Cavalier", 8, 7, { up: true }],
				["Pikeman", 10, 5, { up: true }],
				["Archer", 7, 8, { up: true }],
				["Swordsman", 8, 8, { up: true }]
			],
			//The undead (26 energy with Arcdual): pickets out front, a middle group
			//by the rocks, and Arcdual's guard
			foes: [
				["Skeleton", 12, 5], ["Skeleton", 12, 8], ["Zombie", 12, 6], ["Spider", 13, 6],
				["Ghost", 16, 5], ["Revenant", 16, 8], ["Ghoul", 17, 6],
				["Vigil Knight", 18, 8], ["Necromonger", 19, 8]
			],
			paths: {},
			units: [
				{ at: [12, 5], behaviour: "leash", radius: 3 },
				{ at: [12, 8], behaviour: "leash", radius: 3 },
				{ at: [12, 6], behaviour: "leash", radius: 3 },
				{ at: [13, 6], behaviour: "leash", radius: 3 },
				{ at: [16, 5], behaviour: "leash", radius: 3 },
				{ at: [16, 8], behaviour: "leash", radius: 3 },
				{ at: [17, 6], behaviour: "leash", radius: 3 },
				{ at: [18, 8], behaviour: "sortie" }, //Vigil Knight: holds the choke, strikes out and back
				{ at: [19, 8], behaviour: "support", stay: true, tend: 1 }, //Necromonger: holds the other one and heals
				{ at: [19, 9], behaviour: "hold" } //Arcdual never leaves his corner
			],
			priority: "Ryelius"
		};
		//H8, The Scorched Front: you have a base, energy, upgrades and a Commander from
		//turn 1. Kill Gorg, the Demon Horde's Commander, on his hill at (18, 6) to win.
		//Two Fiends beside him heal him; every 2nd enemy turn a wave of demons arrives
		//in columns 17 to 19 and marches on your base at (10, 6); come within 3 hexes
		//of Gorg and Pit Brutes appear at his side (scCampaignBodyguards).
		_levels[$ "rmLevelH8"] = {
			//Paths end next to your base (at 10, 6)
			paths: {
				north: [[16, 5], [15, 5], [14, 5], [13, 5], [12, 5], [11, 6]],
				middle: [[16, 6], [15, 6], [14, 6], [13, 6], [12, 6], [11, 6]],
				south: [[16, 7], [15, 8], [14, 7], [13, 7], [12, 7], [11, 7]]
			},
			foes: [["Fiend", 19, 6], ["Fiend", 19, 7]],
			units: [
				{ at: [18, 6], behaviour: "hold" }, //Gorg never leaves his hill
				{ at: [19, 6], behaviour: "support", stay: true, tend: 1 }, //Fiend: stays by Gorg and heals
				{ at: [19, 7], behaviour: "support", stay: true, tend: 1 } //Fiend
			],
			spawns: scCampaignH8Spawns(),
			//Pit Brutes answer a threat to Gorg: when one of your units is within radius
			//hexes of him, he drops all of them (up to max) at once in front of himself
			//They belong on the two hexes in front of him; dropped anywhere else, they
			//walk there (once it's free) before they hold
			bodyguards: { leader: obGorg, unit: "Pit Brute", radius: 3, max: 2, posts: [[17, 6], [17, 7]] },
			commanderTurn: 1 //(scCommanderTurn) name a Commander from the first turn
		};
		//H9, Raze the Huts: your base, energy, upgrades and a Commander from turn 1, as in
		//H8. Destroy the Demon Horde's three huts (obDemonHutH9, 5 HV each) to win. Each
		//starts with two guards that hold the ground around it. Every 2nd enemy turn the
		//furthest hut, (19, 6), sends a wave at your base until it burns (scCampaignHutWave).
		_levels[$ "rmLevelH9"] = {
			//(Koji's tiles 7,1 / 9,5 / 13,2)
			huts: [[13, 4], [15, 9], [19, 6]],
			hutObject: obDemonHutH9,
			hutWaves: true,
			hutWaveFrom: [19, 6], //only the furthest hut sends waves
			hutWaveSize: 4, //demons a wave: a custom lead, then T1s
			//Paths end next to your base (at 10, 6). They only name the last hexes: a demon
			//walks the shortest way there from whichever hut sent it.
			paths: {
				north: [[12, 5], [11, 6]],
				middle: [[12, 6], [11, 6]],
				south: [[12, 7], [11, 7]]
			},
			//The guards: a Pit Brute on each hut's way in from your side, and a second unit
			foes: [["Pit Brute", 12, 4], ["Imp", 14, 4], //the near hut (13, 4): its only two ways in, both forest
				["Pit Brute", 14, 8], ["Magog", 16, 8], //the middle hut (15, 9)
				["Pit Brute", 18, 6], ["Sin Eater", 19, 7]], //the far hut (19, 6)
			units: [
				{ at: [12, 4], behaviour: "leash", watch: [13, 4], radius: 2 },
				{ at: [14, 4], behaviour: "leash", watch: [13, 4], radius: 2, up: true },
				{ at: [14, 8], behaviour: "leash", watch: [15, 9], radius: 2 },
				{ at: [16, 8], behaviour: "leash", watch: [15, 9], radius: 2 },
				{ at: [18, 6], behaviour: "leash", watch: [19, 6], radius: 2 },
				{ at: [19, 7], behaviour: "support", stay: true, tend: 1 } //Sin Eater: stays by the far hut and heals
			],
			//Hit a hut, or come near one, and the demons around it close up
			defend: [obDemonHutH9],
			defendRadius: 3,
			commanderTurn: 1 //(scCommanderTurn) name a Commander from the first turn
		};
		//H10, The Demon Gate: your base, 10 energy (all of it every turn), upgrades and a
		//Commander from turn 1. Destroy the Demon Horde's base (obDemonBaseH10, 10 HV) at
		//(17, 5) to win. The middle of the map is empty ground: the only walk between the
		//two sides is column 15's south end, (15, 8) and (15, 9). The rock at (15, 5)
		//shuts the north, but flyers cross it, landing next to the demon base at (16, 4)
		//and (16, 5): an Ifrit holds it. Every 2nd enemy turn the base sends a wave from
		//its south-east side (scCampaignBaseWave); every 3rd wave brings a fresh Ifrit to
		//the rock, and the one it relieves flies over at your base (the "back" path).
		_levels[$ "rmLevelH10"] = {
			//(Koji's tile 11,2)
			huts: [[17, 5]],
			hutObject: obDemonBaseH10,
			hutWaves: true,
			hutWaveFrom: [17, 5],
			hutWaveKind: "base", //scCampaignBaseWave, not H9's scCampaignHutWave
			hutWaveSize: 5, //demons a wave: a custom lead, a T2, then T1s
			//Where a wave appears, in order (the base's south-east side, clear of its guards)
			hutWaveHexes: [[18, 6], [19, 6], [18, 7], [19, 7], [17, 8], [18, 8], [19, 8], [17, 9], [19, 9], [19, 5]],
			rock: [15, 5], //the Ifrit's post
			rockLaunch: [16, 4], //where a wave's Ifrit appears, next to the rock (left free by the guards)
			rockEvery: 3, //every 3rd wave the last demon is an Ifrit for the rock
			//Paths end next to your base (at 10, 6). They only name the last hexes: a demon
			//walks the shortest way there (through the south end of column 15). "back" is
			//the relieved Ifrit's raid, over the rock and along the north.
			paths: {
				north: [[12, 5], [11, 6]],
				middle: [[12, 6], [11, 6]],
				south: [[12, 7], [11, 7]],
				back: [[14, 5], [13, 5], [12, 5], [11, 6]]
			},
			//The guards: the Ifrit on the rock, a Pit Brute on the landing, a Magog behind
			//it (it reaches the rock), the Warden on the south face where the walk comes
			//up, and a Sin Eater healing them
			foes: [["Ifrit", 15, 5], ["Pit Brute", 16, 5], ["Magog", 17, 4], ["Infernal Warden", 17, 6], ["Sin Eater", 18, 5]],
			units: [
				{ at: [15, 5], behaviour: "hold", rock: true },
				{ at: [16, 5], behaviour: "hold" },
				{ at: [17, 4], behaviour: "hold" },
				{ at: [17, 6], behaviour: "hold" },
				{ at: [18, 5], behaviour: "support", stay: true, tend: 1 } //Sin Eater: stays by the base and heals
			],
			//Hit the base, or come near it, and the demons around it close up
			defend: [obDemonBaseH10],
			defendRadius: 3,
			commanderTurn: 1 //(scCommanderTurn) name a Commander from the first turn
		};
		//H6, Hold the Line: survive surviveTurns enemy turns. Voranthos is gone, so no
		//Undying, but his leaderless host throws everything at the town in the middle
		//of the map. A squad level: no base, no energy, no deploying. The town has its
		//own health (obTownH6): lose it, or the whole squad once no more help is due,
		//and you lose.
		_levels[$ "rmLevelH6"] = {
			surviveTurns: 15,
			squad: true,
			//Rocks at (15, 5) and (15, 9) leave three open hexes on column 15, (15, 6) to
			//(15, 8), in front of the town at (14, 6). Most of the horde walks to the
			//town (each path ends next to it, then they hit it); a few circle round it
			//and come at it from behind, (13, 6) / (13, 7), where your help arrives.
			paths: {
				north: [[16, 5], [15, 6], [14, 5]],
				east: [[16, 6], [15, 7]],
				south: [[16, 7], [15, 8], [14, 7]],
				behindN: [[16, 5], [15, 6], [14, 5], [13, 5], [13, 6]],
				behindS: [[16, 7], [15, 8], [14, 8], [13, 8], [13, 7]]
			},
			units: [],
			town: obTownH6, //its own health; hits on it come from "townAttack"
			//The town guard at the start: [unit, col, row]
			garrison: [["Swordsman", 15, 6], ["Pikeman", 15, 7], ["Swordsman", 15, 8], ["Monk", 13, 6], ["Archer", 13, 7]],
			//Help on the way: at the start of your turn N these units arrive on the first
			//free reinforceHexes (where your deploy zone was), ready to move. It takes them
			//a few turns to reach the town.
			reinforce: [
				[2, ["Swordsman", "Swordsman", "Archer"]],
				[4, ["Cavalier", "Monk"]],
				[6, ["Paladin", "Pikeman", "Archer"]],
				[9, ["Griffin", "Cavalier"]],
				[12, ["Ryelius"]] //a final stand: lose him and you lose (obRyelius Destroy)
			],
			reinforceHexes: [[10, 5], [10, 7], [9, 5], [9, 8], [8, 5], [8, 7], [7, 6], [7, 7]],
			//No building: they march in from the far east (columns 18 and 19)
			spawns: scCampaignH6Spawns(),
			backlog: true, //a unit with no room to arrive comes next turn instead
			barrierCol: 16, //your units can't enter the four eastern columns (16 to 19)
			reckless: true, //the horde attacks whatever it reaches, whatever the odds
			marchIn: true //units arrive on the move (no first-turn wait)
		};
		//Tutorial lesson 1, First Steps (see scTutorial): your Pikeman walks across an
		//empty field to the Clan base (obTutorialBase, 2 HV) at (16, 6). No enemy units,
		//so the enemy turns pass at once. The board is in full view.
		_levels[$ "rmTutorial1"] = {
			tutorial: 1,
			fog: false,
			paths: {},
			units: [],
			garrison: [["Pikeman", 12, 6]]
		};
		//Tutorial lessons 2 to 8 (see scTutorial for each lesson's steps). foes are
		//[type, col, row] units the level places for the enemy; units gives them their
		//behaviour ("idle": never acts, "script": the listed orders, then idle).
		//Lesson 2, Calling Reinforcements: no enemy units, just deploying.
		_levels[$ "rmTutorial2"] = {
			tutorial: 2,
			fog: false,
			paths: {},
			units: [],
			garrison: []
		};
		//Lesson 3, Steel Meets Steel: Goblin A at full health, Goblin B on 1 HV.
		_levels[$ "rmTutorial3"] = {
			tutorial: 3,
			fog: false,
			paths: {},
			foes: [["Goblin", 13, 5], ["Goblin", 13, 7]],
			units: [
				{ at: [13, 5], behaviour: "idle" },
				{ at: [13, 7], behaviour: "idle", hv: 1 }
			],
			garrison: [["Swordsman", 12, 5], ["Pikeman", 12, 7]]
		};
		//Lesson 4, Eyes on the Ridge: the Centaur steps up on the enemy's first turn and
		//shoots the Swordsman on its second.
		_levels[$ "rmTutorial4"] = {
			tutorial: 4,
			fog: false,
			paths: {},
			foes: [["Goblin", 12, 6], ["Centaur", 14, 4]],
			units: [
				{ at: [12, 6], behaviour: "idle" },
				{ at: [14, 4], behaviour: "script", script: [[1, { move: [13, 5] }], [2, { attack: "Swordsman" }]] }
			],
			garrison: [["Archer", 10, 5], ["Swordsman", 11, 7]]
		};
		//Lesson 5, Lay of the Land: both Goblins stand in Mud (so each hits for 1); the
		//lower one hits the Swordsman (1 HV, in the Forest) on the enemy's first turn.
		_levels[$ "rmTutorial5"] = {
			tutorial: 5,
			fog: false,
			paths: {},
			foes: [["Goblin", 15, 5], ["Goblin", 13, 7]],
			units: [
				{ at: [15, 5], behaviour: "idle" },
				{ at: [13, 7], behaviour: "script", script: [[1, { attack: "Swordsman" }]] }
			],
			garrison: [["Pikeman", 13, 5], ["Cavalier", 16, 8], ["Swordsman", 12, 7, { hv: 1 }]]
		};
		//Lesson 6, Know Your Troops: the Goblin at (14, 6) hits the Paladin with a 2 that
		//the Paladin's armour always blocks (forced rolls: damage 2, armour roll 1).
		_levels[$ "rmTutorial6"] = {
			tutorial: 6,
			fog: false,
			paths: {},
			foes: [["Goblin", 14, 5], ["Goblin", 14, 6], ["Centaur", 16, 8]],
			units: [
				{ at: [14, 5], behaviour: "idle" },
				{ at: [14, 6], behaviour: "script", script: [[1, { attack: "Paladin", rolls: [2, 1] }]] },
				{ at: [16, 8], behaviour: "idle" }
			],
			garrison: [["Monk", 12, 6], ["Paladin", 13, 6, { hv: 4 }], ["Griffin", 14, 8], ["Cavalier", 12, 4]]
		};
		//Lesson 7, Into the Fog: fog on; two Goblins in ambush in the forest, a Centaur
		//guarding behind them.
		_levels[$ "rmTutorial7"] = {
			tutorial: 7,
			paths: {},
			foes: [["Goblin", 15, 5], ["Goblin", 15, 6], ["Centaur", 16, 6]],
			units: [
				{ at: [15, 5], behaviour: "ambush" },
				{ at: [15, 6], behaviour: "ambush" },
				{ at: [16, 6], behaviour: "guard" }
			],
			garrison: [["Archer", 12, 6], ["Pikeman", 12, 5], ["Pikeman", 12, 7], ["Cavalier", 11, 6]]
		};
		//Lesson 8, Command and Upgrade: starts on your 13th turn (turn 25) with 10 Energy.
		_levels[$ "rmTutorial8"] = {
			tutorial: 8,
			fog: false,
			startTurn: 25,
			startEnergy: 10,
			paths: {},
			foes: [["Goblin", 11, 5], ["Ogre", 15, 6], ["Goblin", 15, 7]],
			units: [
				{ at: [11, 5], behaviour: "idle" },
				{ at: [15, 6], behaviour: "guard" },
				{ at: [15, 7], behaviour: "guard" }
			],
			garrison: [["Paladin", 12, 6], ["Archer", 13, 7]]
		};
	}
	var _name = room_get_name(room);
	var _l = _levels[$ _name];
	if !is_struct(_l) { return undefined; }
	//Difficulty (obGameMaster.campLevel): a level's easy / hard struct replaces those keys
	static _byLevel = {};
	var _key = (obGameMaster.campLevel == 1) ? "easy" : ((obGameMaster.campLevel == 3) ? "hard" : "");
	if _key == "" || !variable_struct_exists(_l, _key) { return _l; }
	var _cached = _byLevel[$ _name + ":" + _key];
	if is_struct(_cached) { return _cached; }
	var _m = {};
	var _names = variable_struct_get_names(_l);
	for (var i = 0; i < array_length(_names); i++) { _m[$ _names[i]] = _l[$ _names[i]]; }
	var _over = _l[$ _key];
	_names = variable_struct_get_names(_over);
	for (var i = 0; i < array_length(_names); i++) { _m[$ _names[i]] = _over[$ _names[i]]; }
	_byLevel[$ _name + ":" + _key] = _m;
	return _m;
}

/// H6's waves, one entry per enemy turn: two quiet turns to set up, then an onslaught
/// that never lets up (5 units a turn rising to 10, about 100 in all). T2s from the
/// 6th turn, T3s from the 8th, upgraded units in the last waves. Each entry is
/// [type, count, how] or [type, count, how, "up"]; "gates" = a random lane's path
/// (north, east or south to the town; 1 in 5 goes around the rocks to your base).
function scCampaignH6Spawns()
{
	//Squad version (66 undead): a light opening while the town guard is alone (1, 2, 2,
	//3, 3), then 4-5 a turn as your help walks up, 6-7 at the end
	static _waves = [
		[["Skeleton", 1, "gates"]],
		[["Zombie", 2, "gates"]],
		[["Skeleton", 1, "gates"], ["Zombie", 1, "gates"]],
		[["Skeleton", 2, "gates"], ["Zombie", 1, "gates"]],
		[["Zombie", 2, "gates"], ["Skeleton", 1, "gates"]],
		[["Skeleton", 2, "gates"], ["Zombie", 1, "gates"], ["Ghost", 1, "hunt"]],
		[["Zombie", 2, "gates"], ["Skeleton", 1, "gates"], ["Necromancer", 1, "support"]],
		[["Skeleton", 3, "gates"], ["Zombie", 1, "gates"]],
		[["Skeleton", 2, "gates"], ["Zombie", 2, "gates"], ["Ghost", 1, "hunt"]],
		[["Skeleton", 2, "gates"], ["Zombie", 1, "gates"], ["Darkrider", 1, "gates"], ["Ghost", 1, "hunt"]],
		[["Skeleton", 4, "gates", "up"], ["Zombie", 2, "gates"]],
		[["Skeleton", 2, "gates"], ["Zombie", 2, "gates", "up"], ["Ghost", 2, "hunt"]],
		[["Skeleton", 3, "gates", "up"], ["Zombie", 2, "gates"], ["Darkrider", 1, "gates"], ["Vigil Knight", 1, "gates"]],
		[["Skeleton", 3, "gates", "up"], ["Zombie", 2, "gates", "up"], ["Revenant", 1, "hunt"], ["Ghost", 1, "hunt"]],
		[["Skeleton", 2, "gates", "up"], ["Zombie", 2, "gates", "up"], ["Vigil Knight", 1, "gates"], ["Revenant", 1, "hunt"], ["Ghoul", 1, "gates"]]
	];
	//Where they arrive: the two easternmost columns (the first free hex is used; each
	//unit starts its search at a different hex so a wave spreads out)
	static _hexes = [[18, 4], [18, 5], [18, 6], [18, 7], [18, 8], [19, 5], [19, 6], [19, 7], [19, 8], [19, 9]];
	//Each unit picks one at random: 15 of 19 straight at the town, 4 of 19 round to its back
	var _gates = ["north", "east", "south", "north", "east", "south", "north", "east", "south",
		"north", "east", "south", "north", "east", "south", "behindN", "behindS", "behindN", "behindS"];
	var _out = [];
	for (var w = 0; w < array_length(_waves); w++)
	{
		var _turn = [];
		for (var e = 0; e < array_length(_waves[w]); e++)
		{
			var _g = _waves[w][e];
			var _how = (_g[2] == "gates") ? _gates : _g[2];
			for (var k = 0; k < _g[1]; k++)
			{
				var _start = (array_length(_turn) * 3) mod array_length(_hexes);
				var _opts = [];
				for (var i = 0; i < array_length(_hexes); i++)
				{
					var _h = _hexes[(i + _start) mod array_length(_hexes)];
					var _o = [_g[0], _h[0], _h[1], _how];
					if array_length(_g) > 3 { array_push(_o, _g[3]); }
					array_push(_opts, _o);
				}
				array_push(_turn, _opts);
			}
		}
		array_push(_out, _turn);
	}
	return _out;
}

/// H8's waves: one every 2nd enemy turn (from the 2nd), on the free hexes of columns
/// 17 to 19 (the front column first). Each wave is a plain T1 demon and an upgraded
/// one (every 2nd wave a Gog or Fiend in place of the plain one), marching on your base, led by a custom demon (Fury, Cerberus, Magog,
/// Cinderwing, Sin Eater in turn); every 4th wave the Infernal Warden leads instead.
function scCampaignH8Spawns()
{
	static _hexes = [[17, 5], [17, 6], [17, 7], [17, 8], [18, 5], [18, 7], [18, 4], [18, 8], [19, 5], [19, 8]];
	var _t1 = ["Imp", "Minion", "Darkhound"];
	var _t2 = ["Fiend", "Gog"];
	var _lead = [["Fury", "hunt"], ["Cerberus", "hunt"], ["Magog", ["north", "middle", "south"]],
		["Cinderwing", ["raid:north", "raid:south"]], ["Sin Eater", "support"]];
	var _lanes = ["north", "middle", "south"];
	var _out = [];
	for (var w = 1; w <= 20; w++) //20 waves (40 enemy turns), then it starts over
	{
		var _wave = [
			(w mod 2 == 0) ? [_t2[(w div 2) mod 2], _lanes] : [_t1[w mod 3], _lanes], //every 2nd wave a T2 in place of the plain T1
			[_t1[(w - 1) mod 3], _lanes, "up"],
			(w mod 4 == 0) ? ["Infernal Warden", "middle"] : _lead[(w - 1) mod 5]
		];
		var _turn = [];
		for (var e = 0; e < array_length(_wave); e++)
		{
			var _g = _wave[e];
			var _start = (e * 3) mod array_length(_hexes); //each unit starts its search further along
			var _opts = [];
			for (var i = 0; i < array_length(_hexes); i++)
			{
				var _h = _hexes[(i + _start) mod array_length(_hexes)];
				var _o = [_g[0], _h[0], _h[1], _g[1]];
				if array_length(_g) > 2 { array_push(_o, _g[2]); }
				array_push(_opts, _o);
			}
			array_push(_turn, _opts);
		}
		array_push(_out, []); //the quiet turn
		array_push(_out, _turn);
	}
	return _out;
}

/// H9's waves: every 2nd enemy turn (from the 2nd) the furthest hut (the level's
/// hutWaveFrom hex) sends hutWaveSize demons at your base, for as long as it stands; the
/// nearer huts send none, so burning them doesn't ease the waves. The first is a custom
/// demon to lead (Fury, Cerberus, Magog, Cinderwing, Sin Eater in turn; every 8th wave
/// the Infernal Warden), then T1s, upgraded and plain in turn (every 2nd wave the 4th is a
/// Fiend or Gog instead). Each demon appears on
/// the free hex nearest the hut (within 2), on the side away from your base. Returns
/// this enemy turn's spawns, in the shape of one entry of a level's spawns list.
function scCampaignHutWave(_l)
{
	var _ct = obGameMaster.campTurn;
	if _ct mod 2 == 0 { return []; } //the quiet turn
	var _w = (_ct + 1) div 2;
	var _hut = noone;
	var _from = _l.hutWaveFrom;
	with (_l.hutObject)
	{
		if dead == false && scHexCol(x) == _from[0] && scHexRow(x, y) == _from[1] { _hut = id; }
	}
	if _hut == noone { return []; } //burned: no more waves
	var _t1 = ["Imp", "Minion", "Darkhound"];
	var _t2 = ["Gog", "Fiend"];
	var _leads = [["Fury", "hunt"], ["Cerberus", "hunt"], ["Magog", ["north", "middle", "south"]],
		["Cinderwing", ["raid:north", "raid:south"]], ["Sin Eater", "support"]];
	var _lanes = ["north", "middle", "south"];
	var _roles = [(_w mod 8 == 0) ? ["Infernal Warden", "middle"] : _leads[(_w - 1) mod 5]];
	for (var k = 1; k < _l.hutWaveSize; k++)
	{
		var _r = [_t1[(_w - 2 + k) mod 3], _lanes];
		if k mod 2 == 1 { array_push(_r, "up"); }
		if k == 3 && _w mod 2 == 0 { _r = [_t2[(_w div 2) mod 2], _lanes]; } //every 2nd wave a T2 in the 4th slot
		array_push(_roles, _r);
	}
	var _base = instance_exists(obPlayer1Base) ? instance_find(obPlayer1Base, 0) : noone;
	var _hc = scHexCol(_hut.x), _hr = scHexRow(_hut.x, _hut.y);
	//The hexes within 2 of the hut: nearest first, then furthest from your base
	var _cand = [];
	for (var c = _hc - 2; c <= _hc + 2; c++)
	{
		for (var r = _hr - 3; r <= _hr + 3; r++)
		{
			var _t = scHexTileAt(c, r);
			if _t == noone { continue; }
			var _d = scHexDistance(_t, _hut);
			if _d < 1 || _d > 2 { continue; }
			if variable_instance_exists(_t, "passable") && _t.passable != true && _t.passable != "true" { continue; }
			if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
			array_push(_cand, [_d * 100 - ((_base == noone) ? 0 : scHexDistance(_t, _base)), c, r]);
		}
	}
	array_sort(_cand, function(_a, _b) { return _a[0] - _b[0]; });
	var _turn = [];
	for (var e = 0; e < array_length(_roles); e++)
	{
		var _g = _roles[e];
		var _opts = [];
		for (var i = 0; i < array_length(_cand); i++)
		{
			var _o = [_g[0], _cand[i][1], _cand[i][2], _g[1]];
			if array_length(_g) > 2 { array_push(_o, _g[2]); }
			array_push(_opts, _o);
		}
		if array_length(_opts) > 0 { array_push(_turn, _opts); }
	}
	return _turn;
}

/// H10's waves: every 2nd enemy turn (from the 2nd) the demon base sends hutWaveSize
/// demons at your base for as long as it stands: a custom demon to lead (Fury, Cerberus,
/// Magog, Cinderwing, Sin Eater in turn), a T2 (Gog or Fiend in turn), then T1s,
/// upgraded and plain in turn. They appear on the level's hutWaveHexes, the first free
/// ones in order. Every rockEvery-th wave the last one is an Ifrit instead: it appears
/// on rockLaunch, next to the rock, and goes to hold it ("rock", see
/// scCampaignRockRelief). Returns this enemy turn's spawns, in the shape of one entry of
/// a level's spawns list.
function scCampaignBaseWave(_l)
{
	var _ct = obGameMaster.campTurn;
	if _ct mod 2 == 0 { return []; } //the quiet turn
	var _w = (_ct + 1) div 2;
	var _base = noone;
	with (_l.hutObject) { if dead == false { _base = id; } }
	if _base == noone { return []; } //destroyed: no more waves
	var _t1 = ["Imp", "Minion", "Darkhound"];
	var _t2 = ["Gog", "Fiend"];
	var _leads = [["Fury", "hunt"], ["Cerberus", "hunt"], ["Magog", ["north", "middle", "south"]],
		["Cinderwing", ["raid:north", "raid:south"]], ["Sin Eater", "support"]];
	var _lanes = ["north", "middle", "south"];
	var _roles = [_leads[(_w - 1) mod 5], [_t2[_w mod 2], _lanes]];
	for (var k = 0; array_length(_roles) < _l.hutWaveSize; k++)
	{
		var _r = [_t1[(_w + k) mod 3], _lanes];
		if k mod 2 == 0 { array_push(_r, "up"); }
		array_push(_roles, _r);
	}
	var _rock = variable_struct_exists(_l, "rockEvery") && _l.rockEvery > 0 && _w mod _l.rockEvery == 0;
	if _rock { _roles[array_length(_roles) - 1] = ["Ifrit", "rock"]; }
	var _turn = [];
	for (var e = 0; e < array_length(_roles); e++)
	{
		var _g = _roles[e];
		var _hexes = _l.hutWaveHexes;
		if !is_array(_g[1]) && _g[1] == "rock" { _hexes = array_concat([_l.rockLaunch], _hexes); } //next to the rock first
		var _opts = [];
		for (var i = 0; i < array_length(_hexes); i++)
		{
			var _o = [_g[0], _hexes[i][0], _hexes[i][1], _g[1]];
			if array_length(_g) > 2 { array_push(_o, _g[2]); }
			array_push(_opts, _o);
		}
		array_push(_turn, _opts);
	}
	return _turn;
}

/// H10: a wave's Ifrit (_u, just spawned) is sent to hold the rock. The one holding it
/// now, if it still stands, is relieved: it raids your base along the "back" path, over
/// the rock and along the north. The new one waits next to the rock until it's free,
/// then holds it (aiPost, scCampaignToPost).
function scCampaignRockRelief(_l, _u)
{
	with (obAbsoluteUnit)
	{
		if id == _u || pController != obPlayer2 || dying == true { continue; }
		if !variable_instance_exists(id, "aiRock") || aiRock != true { continue; }
		aiRock = false;
		aiPost = undefined;
		aiBehaviour = "raid";
		aiPath = "back";
		aiStep = 0;
	}
	scCampaignAdopt(_u, "hold", "");
	_u.aiRock = true;
	_u.aiPost = _l.rock;
}

/// H1: one of your units is close to the sentry's post (within 4 hexes), or noone.
function scCampaignSentryFoe(_l)
{
	var _p = _l.sentry.post;
	var _px = scHexX(_p[0]), _py = scHexY(_p[0], _p[1]);
	var _foe = noone, _foeD = 5;
	with (obAbsoluteUnit)
	{
		if pController != obPlayer1 || dying == true { continue; }
		var _d = scHexDistanceXY(x, y, _px, _py);
		if _d < _foeD { _foeD = _d; _foe = id; }
	}
	return _foe;
}

/// H1: a new sentry unit (_u) spawned. With your units close by, the watch stays put and
/// the new one joins the defence ("guard", so it plugs gaps by the outpost) until the
/// coast is clear (scCampaignSentryTick); otherwise it takes over at once.
function scCampaignSentryRelief(_l, _u)
{
	if scCampaignSentryFoe(_l) != noone
	{
		scCampaignAdopt(_u, "guard", "");
		_u.aiSentryWait = true;
		return;
	}
	scCampaignSentryHandover(_l, _u);
}

/// H1, start of each enemy turn: a sentry unit still waiting takes over once none of
/// your units is close.
function scCampaignSentryTick(_l)
{
	if !variable_struct_exists(_l, "sentry") || scCampaignSentryFoe(_l) != noone { return; }
	var _next = noone;
	with (obAbsoluteUnit)
	{
		if pController == obPlayer2 && dying == false && variable_instance_exists(id, "aiSentryWait") && aiSentryWait == true { _next = id; }
	}
	if _next == noone { return; }
	_next.aiSentryWait = false;
	scCampaignSentryHandover(_l, _next);
}

/// H1: _u takes over the level's sentry post; the one it relieves marches down one of
/// the sentry's lanes (at random, but not one whose first hex is taken, so the two
/// don't block each other at the post).
function scCampaignSentryHandover(_l, _u)
{
	var _s = _l.sentry;
	with (obAbsoluteUnit)
	{
		if id == _u || pController != obPlayer2 || dying == true { continue; }
		if !variable_instance_exists(id, "aiSentry") || aiSentry != true { continue; }
		var _lanes = [];
		for (var i = 0; i < array_length(_s.lanes); i++)
		{
			var _first = _l.paths[$ _s.lanes[i]][0];
			var _t = scHexTileAt(_first[0], _first[1]);
			var _here = scHexCol(x) == _first[0] && scHexRow(x, y) == _first[1];
			if _here || (_t != noone && _t.occupied == false && !position_meeting(_t.x, _t.y, obAbsoluteUnit)) { array_push(_lanes, _s.lanes[i]); }
		}
		if array_length(_lanes) == 0 { _lanes = _s.lanes; }
		aiSentry = false;
		aiPost = undefined;
		aiBehaviour = "path";
		aiPath = _lanes[scRoll(0, array_length(_lanes) - 1)];
		aiStep = 0;
	}
	scCampaignAdopt(_u, "hold", "");
	_u.aiSentry = true;
	_u.aiPost = _s.post;
}

/// H1: with your units closing in on the outpost, the sentry steps from its post into
/// the empty hex next to the outpost that is nearest them, putting itself between you
/// and the outpost (it walks back to its post once you've gone, scCampaignToPost).
/// If one of your units is a step away from being hit, it steps up to strike instead.
/// True if it moved.
function scCampaignSentryGuard(_ctx, _l)
{
	if !variable_struct_exists(_l, "sentry") { return false; }
	var _u = noone;
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _m = _ctx.mine[i];
		if variable_instance_exists(_m, "aiSentry") && _m.aiSentry == true { _u = _m; }
	}
	if _u == noone || _u.moves < 1 || _u.moving == true || scCampaignEngaged(_ctx, _u) { return false; }
	//The defended building next to the post
	var _p = _l.sentry.post;
	var _px = scHexX(_p[0]), _py = scHexY(_p[0], _p[1]);
	var _blds = scCampaignDefended(_l);
	var _bld = noone;
	for (var b = 0; b < array_length(_blds); b++) { if scHexDistanceXY(_blds[b].x, _blds[b].y, _px, _py) <= 1 { _bld = _blds[b]; } }
	if _bld == noone { return false; }
	var _threat = scCampaignThreat(_ctx, _bld);
	if _threat == noone { return false; }
	//One of your units a step away from being hit: step up and strike (it attacks from
	//there next, scAiBestAttack), from a hex next to the outpost if it can
	if _u.attacks >= 1
	{
		var _hit = noone, _hitS = scCampaignAttackBar();
		var _near = scAiNeighbours(scHexCol(_u.x), scHexRow(_u.x, _u.y), _ctx.map);
		for (var a = 0; a < array_length(_near); a++)
		{
			var _t = _near[a];
			if _t.occupied == true || _t.occupier != noone || position_meeting(_t.x, _t.y, obAbsoluteUnit) || !scTileWalkable(_t, _u) { continue; }
			var _byBld = (scHexDistanceXY(_t.x, _t.y, _bld.x, _bld.y) <= 1);
			for (var j = 0; j < array_length(_ctx.targets); j++)
			{
				var _f = _ctx.targets[j];
				if scHexDistanceXY(_t.x, _t.y, _f.x, _f.y) > 1 { continue; }
				var _s = scAiAttackScore(_u, _f) + scAiJitter() + (_byBld ? 0.3 : 0);
				if _s > _hitS { _hitS = _s; _hit = _t; }
			}
		}
		if _hit != noone && scAiTry({ type: "move", seat: 1, unit: _u.uid, col: scHexCol(_hit.x), row: scHexRow(_hit.x, _hit.y) })
		{
			_u.aiPost = _l.sentry.post; //back to its post once you've gone
			return true;
		}
	}
	//Where it stands now, or an empty hex next to the building one step away: whichever is nearest the threat
	var _best = noone, _bestD = scHexDistance(_u, _threat);
	var _adj = scAiNeighbours(scHexCol(_bld.x), scHexRow(_bld.x, _bld.y), _ctx.map);
	for (var a = 0; a < array_length(_adj); a++)
	{
		var _t = _adj[a];
		if _t.occupied == true || _t.occupier != noone || position_meeting(_t.x, _t.y, obAbsoluteUnit) { continue; }
		if !scTileWalkable(_t, _threat) || !scTileWalkable(_t, _u) || scHexDistance(_t, _u) != 1 { continue; }
		var _d = scHexDistance(_t, _threat);
		if _d < _bestD { _bestD = _d; _best = _t; }
	}
	if _best == noone { return false; }
	if scAiTry({ type: "move", seat: 1, unit: _u.uid, col: scHexCol(_best.x), row: scHexRow(_best.x, _best.y) })
	{
		_u.aiPost = _l.sentry.post; //back to its post once you've gone
		return true;
	}
	return false;
}

/// Units with a block list (H2's Raider, H3's Troll and Ogre): while one of the level's
/// defend buildings is threatened (or a foe is near one of its defendHexes), step to the first free hex of the list and hold it (it's left out of the
/// rest of the action, so leash and plug don't pull it away). True if one moved.
function scCampaignBlock(_ctx, _l)
{
	if !variable_struct_exists(_l, "defend") { return false; }
	var _blds = scCampaignDefended(_l);
	var _threat = noone;
	for (var b = 0; b < array_length(_blds) && _threat == noone; b++) { _threat = scCampaignThreat(_ctx, _blds[b]); }
	if _threat == noone && variable_struct_exists(_l, "defendHexes") && array_length(_blds) > 0
	{
		//H3: or one of your units near a defended hex (the gate)
		for (var d = 0; d < array_length(_l.defendHexes) && _threat == noone; d++)
		{
			var _dh = _l.defendHexes[d];
			var _dx = scHexX(_dh.at[0]), _dy = scHexY(_dh.at[0], _dh.at[1]);
			for (var i = 0; i < array_length(_ctx.targets); i++) { if scHexDistanceXY(_ctx.targets[i].x, _ctx.targets[i].y, _dx, _dy) <= _dh.radius { _threat = _ctx.targets[i]; break; } }
		}
	}
	if _threat == noone { return false; }
	var _free = [];
	var _moved = false;
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if !variable_instance_exists(_u, "aiBlock") || !is_array(_u.aiBlock) { array_push(_free, _u); continue; }
		var _c = scHexCol(_u.x), _r = scHexRow(_u.x, _u.y);
		var _goal = undefined;
		for (var k = 0; k < array_length(_u.aiBlock); k++)
		{
			var _h = _u.aiBlock[k];
			if _h[0] == _c && _h[1] == _r { _goal = _h; break; } //on the best free one already
			var _t = scHexTileAt(_h[0], _h[1]);
			if _t == noone || _t.occupied == true || _t.occupier != noone || position_meeting(_t.x, _t.y, obAbsoluteUnit) { continue; }
			_goal = _h; break;
		}
		if is_undefined(_goal) { array_push(_free, _u); continue; } //all taken: plays its behaviour
		if (_goal[0] != _c || _goal[1] != _r) && !_moved && _u.moves >= 1 && _u.moving == false && !scCampaignEngaged(_ctx, _u)
		{
			var _step = scCampaignStepTo(_u, _goal[0], _goal[1], _ctx.map);
			if is_array(_step) && scAiTry({ type: "move", seat: 1, unit: _u.uid, col: _step[0], row: _step[1] }) { _moved = true; }
		}
		//(held: not in the rest of the action)
	}
	if _moved { return true; }
	_ctx.mine = _free;
	return false;
}

/// Level key emerge: { unit, at: [c, r], near: [c, r], radius, who }: once per level, at
/// the start of an enemy turn when the unit named who (Ryelius) is within radius of
/// near, the unit appears on at (or the nearest free hex within 2) and hunts (H4's
/// Mega Wurm, out of the water).
function scCampaignEmerge(_l)
{
	if !variable_struct_exists(_l, "emerge") { return; }
	var _gm = obGameMaster;
	if variable_instance_exists(_gm, "campEmerged") && _gm.campEmerged == true { return; }
	var _em = _l.emerge;
	var _nx = scHexX(_em.near[0]), _ny = scHexY(_em.near[0], _em.near[1]);
	var _seen = false;
	with (obAbsoluteUnit)
	{
		if pController == obPlayer1 && dying == false && name == _em.who && scHexDistanceXY(x, y, _nx, _ny) <= _em.radius { _seen = true; }
	}
	if !_seen { return; }
	var _obj = asset_get_index("ob" + string_replace_all(_em.unit, " ", ""));
	if _obj == -1 { return; }
	var _pick = scCampaignSpawnTile([[_em.unit, _em.at[0], _em.at[1], "hunt"]], [], noone);
	if !is_array(_pick) { return; } //no room this turn: next turn
	var _t = _pick[1];
	var _u = instance_create_depth(_t.x, _t.y, 0, _obj);
	scCampaignAdopt(_u, "hunt", "");
	_u.visible = false; //until the fog update says otherwise
	_gm.campEmerged = true;
}

/// The campaign difficulty for the enemy's play: 1 Easy, 2 Normal, 3 Hard (tutorial
/// lessons always play Normal).
function scCampaignLevelNow()
{
	var _l = scCampaignLevel();
	if is_struct(_l) && variable_struct_exists(_l, "tutorial") { return 2; }
	return clamp(obGameMaster.campLevel, 1, 3);
}
/// Score noise: Easy enemies pick their moves loosely, Hard ones play the best they see.
function scCampaignNoise() { static _n = [0, 1.2, 0.3, 0]; return _n[scCampaignLevelNow()]; }
/// Fear of losing units: Easy enemies hang back, Hard ones take more trades.
function scCampaignCaution() { static _c = [0, 0.6, 0.4, 0.2]; return _c[scCampaignLevelNow()]; }
/// The worst attack score still worth making: Easy enemies pass up marginal hits, Hard
/// ones take any hit that pays.
function scCampaignAttackBar() { static _b = [0, 0.6, 0.25, 0.1]; return _b[scCampaignLevelNow()]; }

/// Room Start: the level's huts (H9), on the hexes huts names.
function scCampaignHuts(_l)
{
	if !variable_struct_exists(_l, "huts") { return; }
	for (var i = 0; i < array_length(_l.huts); i++)
	{
		var _h = _l.huts[i];
		instance_create_depth(scHexX(_h[0]), scHexY(_h[0], _h[1]), 0, _l.hutObject);
	}
}

/// The standing buildings of the level's defend list: every instance of each object
/// (H9 has three huts of one kind), leaving out any that is dead.
function scCampaignDefended(_l)
{
	var _out = [];
	if !variable_struct_exists(_l, "defend") { return _out; }
	for (var b = 0; b < array_length(_l.defend); b++)
	{
		with (_l.defend[b])
		{
			if !(variable_instance_exists(id, "dead") && dead == true) { array_push(_out, id); }
		}
	}
	return _out;
}

/// H8: a level's bodyguards ({ leader, unit, radius, max }). At the start of the enemy
/// turn, if one of your units is within radius hexes of the leader and fewer than max
/// bodyguards stand, the leader drops all the missing ones at once on the free hexes
/// in front of him (his posts, else the west side facing you; then the free hexes
/// nearest that unit), and they hold there. One that lands off a post walks to a free
/// post first (aiPost, scCampaignToPost).
function scCampaignBodyguards(_l)
{
	if !variable_struct_exists(_l, "bodyguards") { return; }
	var _bg = _l.bodyguards;
	if !instance_exists(_bg.leader) { return; }
	var _lead = instance_find(_bg.leader, 0);
	if _lead.dying == true { return; }
	var _n = 0;
	with (obAbsoluteUnit) { if pController == obPlayer2 && dying == false && variable_instance_exists(id, "aiBodyguard") && aiBodyguard == true { _n++; } }
	if _n >= _bg.max { return; }
	var _threat = noone, _td = 999;
	with (obAbsoluteUnit)
	{
		if pController != obPlayer1 || dying == true { continue; }
		var _d = scHexDistance(id, _lead);
		if _d <= _bg.radius && _d < _td { _td = _d; _threat = id; }
	}
	if _threat == noone { return; }
	var _obj = asset_get_index("ob" + string_replace_all(_bg.unit, " ", ""));
	if _obj == -1 { return; }
	var _lc = scHexCol(_lead.x), _lr = scHexRow(_lead.x, _lead.y);
	var _posts = variable_struct_exists(_bg, "posts") ? _bg.posts : [];
	//Posts already claimed by a standing bodyguard
	var _claimed = [];
	with (obAbsoluteUnit)
	{
		if pController != obPlayer2 || dying == true || !variable_instance_exists(id, "aiBodyguard") || aiBodyguard != true { continue; }
		var _pc = scHexCol(x), _pr = scHexRow(x, y);
		if variable_instance_exists(id, "aiPost") && is_array(aiPost) { _pc = aiPost[0]; _pr = aiPost[1]; }
		array_push(_claimed, string(_pc) + "," + string(_pr));
	}
	var _used = [];
	repeat (_bg.max - _n)
	{
		var _best = noone, _bestS = 999;
		for (var c = _lc - 1; c <= _lc + 1; c++)
		{
			for (var r = _lr - 1; r <= _lr + 1; r++)
			{
				var _t = scHexTileAt(c, r);
				if _t == noone || _t.occupied == true || _t.occupier != noone || array_contains(_used, _t) { continue; }
				//(a unit spawned this same step isn't on its tile's occupied flag yet)
				if position_meeting(_t.x, _t.y, obAbsoluteUnit) { continue; }
				if scHexDistance(_t, _lead) != 1 { continue; }
				if variable_instance_exists(_t, "passable") && _t.passable != true && _t.passable != "true" { continue; }
				var _isPost = false;
				for (var p = 0; p < array_length(_posts); p++) { if _posts[p][0] == c && _posts[p][1] == r { _isPost = true; } }
				var _s = (_isPost ? 0 : ((c < _lc) ? 100 : 200)) + scHexDistance(_t, _threat); //his posts, then in front of him
				if _s < _bestS { _bestS = _s; _best = _t; }
			}
		}
		if _best == noone { break; }
		array_push(_used, _best);
		var _u = instance_create_depth(_best.x, _best.y, 0, _obj);
		scCampaignAdopt(_u, "hold", "");
		_u.aiBodyguard = true;
		_u.aiPost = undefined;
		var _bc = scHexCol(_best.x), _br = scHexRow(_best.x, _best.y);
		var _key = string(_bc) + "," + string(_br);
		var _onPost = false;
		for (var p = 0; p < array_length(_posts); p++) { if _posts[p][0] == _bc && _posts[p][1] == _br { _onPost = true; } }
		if _onPost { array_push(_claimed, _key); }
		else
		{
			//Off a post: claim a free one to walk to
			for (var p = 0; p < array_length(_posts); p++)
			{
				var _pk = string(_posts[p][0]) + "," + string(_posts[p][1]);
				if array_contains(_claimed, _pk) { continue; }
				_u.aiPost = _posts[p];
				array_push(_claimed, _pk);
				break;
			}
		}
		_u.visible = false; //until the fog update says otherwise
	}
}

/// A bodyguard dropped off its post walks there, one hex at a time, once the post is
/// free (it waits where it is while something stands on it), then holds. True if it moved.
function scCampaignToPost(_ctx, _u)
{
	if !variable_instance_exists(_u, "aiPost") || !is_array(_u.aiPost) { return false; }
	var _l = scCampaignLevel();
	if variable_instance_exists(_u, "aiSentry") && _u.aiSentry == true && variable_struct_exists(_l, "sentry") && scCampaignSentryFoe(_l) != noone { return false; } //H1: stays between you and the outpost
	var _c = scHexCol(_u.x), _r = scHexRow(_u.x, _u.y);
	if _c == _u.aiPost[0] && _r == _u.aiPost[1] { _u.aiPost = undefined; _u.aiHome = [_c, _r]; return false; } //there
	if _u.moves < 1 || _u.moving == true { return false; }
	var _t = scHexTileAt(_u.aiPost[0], _u.aiPost[1]);
	if _t == noone || _t.occupied == true || _t.occupier != noone { return false; }
	var _step = scCampaignStepTo(_u, _u.aiPost[0], _u.aiPost[1], _ctx.map);
	return is_array(_step) && scAiTry({ type: "move", seat: 1, unit: _u.uid, col: _step[0], row: _step[1] });
}

/// Survival levels: enemy turns still to come before you win (undefined elsewhere).
function scCampaignTurnsLeft()
{
	if !scCampaignActive() { return undefined; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "surviveTurns") { return undefined; }
	return max(0, _l.surviveTurns - obGameMaster.campTurn);
}

/// scEndTurn, when you end your turn in a survival level: show "N turns remaining"
/// (counted like the turn counter: yours and theirs, 2 a round) in the middle of the
/// screen for a couple of seconds.
function scCampaignHoldBanner()
{
	var _left = scCampaignTurnsLeft();
	if is_undefined(_left) { return; }
	var _l = scCampaignLevel();
	obGameMaster.holdBannerTurns = max(0, _l.surviveTurns * 2 - obGameMaster.turnNumber);
	obGameMaster.holdBanner = 150;
}

/// obGameMaster Draw GUI: the banner, fading in and out.
function scCampaignHoldBannerDraw()
{
	var _gm = obGameMaster;
	if !variable_instance_exists(_gm, "holdBanner") || _gm.holdBanner <= 0 { return; }
	_gm.holdBanner--;
	if scMatchEnded() { _gm.holdBanner = 0; return; }
	var _a = clamp(min(150 - _gm.holdBanner, _gm.holdBanner) / 20, 0, 1);
	var _gw = display_get_gui_width();
	var _gh = display_get_gui_height();
	draw_set_alpha(0.6 * _a);
	draw_set_color(c_black);
	draw_rectangle(0, _gh / 2 - 70, _gw, _gh / 2 + 70, false);
	draw_set_alpha(_a);
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(fnMenu);
	var _n = _gm.holdBannerTurns;
	var _txt;
	if _gm.lang == "brazilian" { _txt = (_n == 1) ? "Resta 1 turno" : "Restam " + string(_n) + " turnos"; }
	else { _txt = (_n == 1) ? "1 turn remaining" : string(_n) + " turns remaining"; }
	scDrawTextTransformed(_gw / 2, _gh / 2, _txt, 1.6, 1.6, 0);
	draw_set_alpha(1);
	draw_set_valign(fa_top);
}

/// The player held out to the end of a survival level.
function scCampaignSurvived()
{
	var _next = "gameover";
	switch (room)
	{
		case rmLevelH6: _next = "H7"; break; //on to H7's briefing
	}
	if _next != "gameover" { obGameMaster.mission = _next; }
	scMatchEnd("P1", "objective", _next);
}

/// Debug: W wins the level on the player's turn where there is no objective building
/// for obNPCBuilding's W to destroy: H5 kills Voranthos, survival levels are survived.
/// Called every step from obGameMaster Step.
function scCampaignDebugWin()
{
	if !keyboard_check_pressed(ord("W")) { return; }
	if !scCampaignActive() || scMatchEnded() || obGameMaster.activePlayer != obPlayer1 { return; }
	if room == rmLevelH5
	{
		with (obVoranthos) { undying = false; BHV = -1; HV = 0; } //he falls (HV is rebuilt from BHV each step, +1 on forest)
		obGameMaster.mission = "H6";
		scMatchEnd("P1", "objective", "H6", 30); //same as his Destroy event; the second call is ignored
	}
	else if room == rmLevelH7
	{
		with (obArcdual) { undying = false; BHV = -1; HV = 0; } //he falls (-1: his forest corner adds 1 HV); his Destroy event ends the level
	}
	else if room == rmLevelH8
	{
		with (obGorg) { undying = false; BHV = -1; HV = 0; } //he falls (-1 in case he stands on forest); his Destroy event ends the level
	}
	else if !is_undefined(scCampaignTurnsLeft()) { scCampaignSurvived(); }
}

/// A level's barrierCol (H6): Player 1's units, flyers too, can't enter that column
/// or any east of it. True if the barrier keeps _unit off _tile.
function scCampaignBarrier(_tile, _unit)
{
	if !variable_instance_exists(_unit, "pController") || _unit.pController != obPlayer1 { return false; }
	if !scCampaignActive() { return false; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "barrierCol") { return false; }
	return scHexCol(_tile.x) >= _l.barrierCol;
}

/// The level's town (H6), or noone.
function scCampaignTown()
{
	if !scCampaignActive() { return noone; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "town") || !instance_exists(_l.town) { return noone; }
	return instance_find(_l.town, 0);
}

/// Any of ours that can hit the town does (it comes before everything else), and one
/// that can step next to it first does that (H6).
function scCampaignTownAttack(_ctx)
{
	var _town = scCampaignTown();
	if _town == noone { return false; }
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.attacks < 1 || _u.tile == "D" { continue; }
		if !scAiReachFrom(_u, _u.x, _u.y, _town, false) { continue; }
		if scAiTry({ type: "townAttack", seat: 1, unit: _u.uid }) { return true; }
	}
	//None next to it yet: one that hasn't moved this turn and can step onto a free hex
	//next to the town does, before it hits any of your units (a melee hit doesn't end
	//its moves, so it used to hit a defender, then walk up with no attack left)
	var _tc = scHexCol(_town.x), _tr = scHexRow(_town.x, _town.y);
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.attacks < 1 || _u.moves < 1 || _u.moved != 0 || _u.moving == true || _u.ranged == true || _u.tile == "D" { continue; }
		if scHexDistance(_u, _town) <= 1 { continue; }
		var _adj = scAiNeighbours(_tc, _tr, _ctx.map);
		for (var k = 0; k < array_length(_adj); k++)
		{
			var _t = _adj[k];
			if scHexDistance(_t, _u) != 1 || _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
			if scAiTry({ type: "move", seat: 1, unit: _u.uid, col: scHexCol(_t.x), row: scHexRow(_t.x, _t.y) }) { return true; }
		}
	}
	return false;
}

/// H1: the level's villages, placed at the start on the hexes villages names, each with
/// its own sprite ([c, r, sprite]).
function scCampaignVillages(_l)
{
	if !variable_struct_exists(_l, "villages") { return; }
	for (var i = 0; i < array_length(_l.villages); i++)
	{
		var _v = _l.villages[i];
		var _b = instance_create_depth(scHexX(_v[0]), scHexY(_v[0], _v[1]), 0, _l.villageObject);
		if array_length(_v) > 2 { _b.sprite_index = _v[2]; }
	}
}

/// H1: the standing village on hex (_c, _r), or noone.
function scCampaignVillageAt(_c, _r)
{
	if !scCampaignActive() { return noone; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "villageObject") { return noone; }
	var _found = noone;
	with (_l.villageObject)
	{
		if dead == false && scHexCol(x) == _c && scHexRow(x, y) == _r { _found = id; }
	}
	return _found;
}

/// H1: the standing village nearest _u, or noone.
function scCampaignVillageNearest(_u)
{
	if !scCampaignActive() { return noone; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "villageObject") { return noone; }
	var _best = noone, _bestD = 999;
	with (_l.villageObject)
	{
		if dead == true { continue; }
		var _d = scHexDistance(id, _u);
		if _d < _bestD { _bestD = _d; _best = id; }
	}
	return _best;
}

/// H1: any of ours that can hit a village does (it comes before everything else), the
/// most damaged village first.
function scCampaignVillageAttack(_ctx)
{
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "villageObject") { return false; }
	var _vils = [];
	with (_l.villageObject) { if dead == false { array_push(_vils, id); } }
	array_sort(_vils, function(_a, _b) { return _a.HV - _b.HV; });
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if _u.attacks < 1 || _u.tile == "D" { continue; }
		for (var v = 0; v < array_length(_vils); v++)
		{
			var _vil = _vils[v];
			if !scAiReachFrom(_u, _u.x, _u.y, _vil, false) { continue; }
			if scAiTry({ type: "villageAttack", seat: 1, unit: _u.uid, col: scHexCol(_vil.x), row: scHexRow(_vil.x, _vil.y) }) { return true; }
		}
	}
	return false;
}

/// "squad" levels (no base): you lose when your last unit is gone (after its death has
/// played out, since a dying unit still counts), unless help is still due (reinforce).
/// Called every step from obGameMaster Step.
function scCampaignWipeCheck()
{
	if !scCampaignActive() || scMatchEnded() { return; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "squad") || _l.squad != true { return; }
	if variable_struct_exists(_l, "reinforce")
	{
		for (var i = 0; i < array_length(_l.reinforce); i++) { if _l.reinforce[i][0] > obPlayer1.turnCount { return; } } //H6: more on the way
	}
	var _left = 0;
	with (obAbsoluteUnit) { if pController == obPlayer1 { _left++; } }
	if _left == 0 { scMatchEnd("P2", "campaignLoss", "gameover", 30); }
}

/// obGameMaster Alarm 0, at the start of each of your turns: the level's reinforce
/// entries for this turn ([turn, [unit, ...]]) arrive on the first free reinforceHexes
/// (H6: where your deploy zone was), ready to move and attack.
function scCampaignReinforce()
{
	if !scCampaignActive() || obGameMaster.activePlayer != obPlayer1 { return; }
	var _l = scCampaignLevel();
	if !variable_struct_exists(_l, "reinforce") || !variable_struct_exists(_l, "reinforceHexes") { return; }
	for (var i = 0; i < array_length(_l.reinforce); i++)
	{
		var _r = _l.reinforce[i];
		if _r[0] != obPlayer1.turnCount { continue; }
		for (var k = 0; k < array_length(_r[1]); k++)
		{
			var _obj = asset_get_index("ob" + string_replace_all(_r[1][k], " ", ""));
			if _obj == -1 { continue; }
			var _spot = noone;
			for (var h = 0; h < array_length(_l.reinforceHexes) && _spot == noone; h++)
			{
				var _t = scHexTileAt(_l.reinforceHexes[h][0], _l.reinforceHexes[h][1]);
				if _t == noone || _t.occupied == true || _t.occupier != noone || position_meeting(_t.x, _t.y, obAbsoluteUnit) { continue; }
				_spot = _t;
			}
			if _spot == noone { continue; } //all taken: that one doesn't come
			var _u = instance_create_depth(_spot.x, _spot.y, 0, _obj);
			_u.pController = obPlayer1;
			if _obj != obRyelius //(his Create counts him already)
			{
				if _u.Tier == 1 { obPlayer1.T1Count++; }
				else if _u.Tier == 2 { obPlayer1.T2Count++; }
				else if _u.Tier == 3 { obPlayer1.T3Count++; }
			}
			_u.moves = _u.maxMoves;
			_u.attacks = (_u.doubleStrike == true) ? 2 : 1;
			if _obj == obRyelius { _u.moves += 1; _u.attacks += 1; } //his first-turn extra move and attack, as in every mission
			_spot.occupied = true; //(obTile Step catches up next step; the next unit takes another hex)
		}
	}
}

/// A path walker at the end of a path to the town that isn't next to it yet: the
/// free hex next to the town nearest to it, as [col, row], or undefined.
function scCampaignTownGoal(_u, _map)
{
	var _town = scCampaignTown();
	if _town == noone { _town = scCampaignVillageNearest(_u); } //H1: the nearest village standing
	if _town == noone || scHexDistance(_u, _town) <= 1 { return undefined; }
	var _adj = scAiNeighbours(scHexCol(_town.x), scHexRow(_town.x, _town.y), _map);
	var _best = undefined, _bestD = 999;
	for (var i = 0; i < array_length(_adj); i++)
	{
		var _t = _adj[i];
		if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
		var _d = scHexDistance(_t, _u);
		if _d < _bestD { _bestD = _d; _best = [scHexCol(_t.x), scHexRow(_t.x, _t.y)]; }
	}
	return _best;
}

/// The level's garrison (H6): your units already on the map at the start.
function scCampaignGarrison(_l)
{
	if !variable_struct_exists(_l, "garrison") { return; }
	for (var i = 0; i < array_length(_l.garrison); i++)
	{
		var _g = _l.garrison[i];
		var _obj = asset_get_index("ob" + string_replace_all(_g[0], " ", ""));
		if _obj == -1 { continue; }
		var _u = instance_create_depth(scHexX(_g[1]), scHexY(_g[1], _g[2]), 0, _obj);
		_u.pController = obPlayer1;
		//They count towards your tier caps
		if _u.Tier == 1 { obPlayer1.T1Count++; }
		else if _u.Tier == 2 { obPlayer1.T2Count++; }
		else if _u.Tier == 3 { obPlayer1.T3Count++; }
		//A 4th entry { hv: n } starts it hurt (scStatCheck adds the terrain on top),
		//{ up: true } starts it upgraded (H7's squad)
		if array_length(_g) > 3 && is_struct(_g[3])
		{
			if variable_struct_exists(_g[3], "up") && _g[3].up == true { scCampaignUpgrade(_u); }
			if variable_struct_exists(_g[3], "hv") { _u.BHV = _g[3].hv; _u.HV = _g[3].hv; }
		}
		_u.moves = _u.maxMoves;
		_u.attacks = (_u.doubleStrike == true) ? 2 : 1;
	}
}

/// Room Start: the level's foes: [type, col, row], each one handed to the enemy
/// (its behaviour comes from units, like a unit placed in the room).
function scCampaignFoes(_l)
{
	if !variable_struct_exists(_l, "foes") { return; }
	for (var i = 0; i < array_length(_l.foes); i++)
	{
		var _f = _l.foes[i];
		var _obj = asset_get_index("ob" + string_replace_all(_f[0], " ", ""));
		if _obj == -1 { continue; }
		instance_create_depth(scHexX(_f[1]), scHexY(_f[1], _f[2]), 0, _obj);
	}
}

/// "script" units: carry out this enemy turn's order, if there is one. True if one
/// acted. An order that can't be carried out (no target in reach) is dropped.
function scCampaignScript(_ctx)
{
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if !variable_instance_exists(_u, "aiBehaviour") || _u.aiBehaviour != "script" { continue; }
		for (var k = 0; k < array_length(_u.aiScript); k++)
		{
			var _o = _u.aiScript[k];
			if _o[0] != obGameMaster.campTurn { continue; }
			var _do = _o[1];
			var _cmd = undefined;
			if variable_struct_exists(_do, "move") && _u.moves >= 1
			{
				_cmd = { type: "move", seat: 1, unit: _u.uid, col: _do.move[0], row: _do.move[1] };
			}
			else if variable_struct_exists(_do, "attack") && _u.attacks >= 1
			{
				//The named unit if it's in reach, else anyone in reach
				var _t = noone;
				for (var j = 0; j < array_length(_ctx.foes); j++)
				{
					var _f = _ctx.foes[j];
					if _f.tile == "D" || !scAiReachFrom(_u, _u.x, _u.y, _f, _u.tile == "D") { continue; }
					if _t == noone || _f.name == _do.attack { _t = _f; }
				}
				if _t != noone
				{
					_cmd = { type: "attack", seat: 1, unit: _u.uid, target: _t.uid };
					if variable_struct_exists(_do, "rolls") { scRollForce(_do.rolls); }
				}
			}
			if !is_undefined(_cmd)
			{
				if scAiTry(_cmd) { return true; }
				scRollForce([]); //it didn't happen: don't leave the forced rolls for another
			}
		}
	}
	return false;
}

/// True in a campaign level run by the director.
function scCampaignActive()
{
	return obGameMaster.gameType == "SP" && !is_undefined(scCampaignLevel());
}

/// Make _u one of Player 2's campaign units with a behaviour.
function scCampaignAdopt(_u, _behaviour, _path)
{
	_u.pController = obPlayer2;
	_u.npc = true;
	_u.image_xscale = -1;
	_u.aiBehaviour = _behaviour;
	_u.aiPath = _path;
	_u.aiStep = 0; //next waypoint on the path
	_u.aiWaited = 0; //enemy turns spent waiting ("pair", "wave")
	_u.aiHome = [scHexCol(_u.x), scHexRow(_u.x, _u.y)]; //its post ("leash", "support")
	_u.aiStepped = -1; //the enemy turn it last took a one-step move on
	_u.aiWatch = undefined; //"leash": the hex it watches (its post if undefined)
	_u.aiRadius = 0; //"leash": how far from it (the level's leashRadius if 0)
	_u.aiStay = false; //"support": never follow the push out
	_u.aiHuntOnSight = false; //turn "hunt" once the level's priority unit is seen
	_u.aiTend = 0; //"support": only heal friends this close to its post (0: anyone near)
	_u.aiScript = []; //"script": its orders by enemy turn
	//The level gives every enemy unit Undying (H5: Voranthos' command)
	var _l = scCampaignLevel();
	if is_struct(_l) && variable_struct_exists(_l, "undying") && _l.undying == true
	{
		var _except = variable_struct_exists(_l, "undyingExcept") ? _l.undyingExcept : [];
		if !array_contains(_except, _u.name) { _u.undying = true; }
	}
}

/// "pair" units wait at their building for a partner, then split one down each of
/// the level's pairLanes. One left waiting pairWait enemy turns goes alone.
/// Runs once at the start of each enemy turn, after the spawns.
function scCampaignPairUp(_l)
{
	if !variable_struct_exists(_l, "pairLanes") { return; }
	var _waiting = [];
	with (obAbsoluteUnit)
	{
		if pController == obPlayer2 && dying == false && variable_instance_exists(id, "aiBehaviour") && aiBehaviour == "pair"
		{
			array_push(_waiting, id);
		}
	}
	var _lanes = _l.pairLanes;
	var _wait = variable_struct_exists(_l, "pairWait") ? _l.pairWait : 3;
	while (array_length(_waiting) >= 2)
	{
		var _a = array_shift(_waiting), _b = array_shift(_waiting);
		//Each takes the lane that starts nearer it, so they don't have to squeeze past
		//each other (a tie: the higher one takes the first lane)
		var _l0 = _l.paths[$ _lanes[0]][0], _l1 = _l.paths[$ _lanes[1 mod array_length(_lanes)]][0];
		var _x0 = scHexX(_l0[0]), _y0 = scHexY(_l0[0], _l0[1]), _x1 = scHexX(_l1[0]), _y1 = scHexY(_l1[0], _l1[1]);
		var _keep = scHexDistanceXY(_a.x, _a.y, _x0, _y0) + scHexDistanceXY(_b.x, _b.y, _x1, _y1);
		var _swap = scHexDistanceXY(_b.x, _b.y, _x0, _y0) + scHexDistanceXY(_a.x, _a.y, _x1, _y1);
		if _swap < _keep || (_swap == _keep && _b.y < _a.y) { var _t = _a; _a = _b; _b = _t; }
		_a.aiBehaviour = "path"; _a.aiPath = _lanes[0]; _a.aiStep = 0;
		_b.aiBehaviour = "path"; _b.aiPath = _lanes[1 mod array_length(_lanes)]; _b.aiStep = 0;
	}
	if array_length(_waiting) == 1
	{
		var _u = _waiting[0];
		_u.aiWaited++;
		if _u.aiWaited > _wait
		{
			_u.aiBehaviour = "path";
			_u.aiPath = _lanes[obGameMaster.campTurn mod array_length(_lanes)];
			_u.aiStep = 0;
		}
	}
}

/// obGameMaster Room Start: set up the level's units (not after loading a save,
/// which already holds them).
function scCampaignRoomStart(_loaded)
{
	if !scCampaignActive() { return; }
	obGameMaster.campTurn = _loaded ? obGameMaster.campTurn : 0;
	if _loaded { return; }
	obGameMaster.campBacklog = []; //spawns still waiting for room ("backlog" levels)
	obGameMaster.campEmerged = false; //H4: the Mega Wurm hasn't come out yet (scCampaignEmerge)
	var _l = scCampaignLevel();
	scCampaignHuts(_l); //H9's demon huts
	scCampaignVillages(_l); //H1's villages
	scCampaignFoes(_l); //units the level places itself (tutorial lessons)
	//remove: [[c, r], ...]: room units this difficulty leaves out (H4's lineups)
	if variable_struct_exists(_l, "remove")
	{
		var _rm = _l.remove;
		with (obAbsoluteUnit)
		{
			if pController == obPlayer1 { continue; }
			var _rc = scHexCol(x), _rr = scHexRow(x, y);
			for (var i = 0; i < array_length(_rm); i++) { if _rm[i][0] == _rc && _rm[i][1] == _rr { instance_destroy(id, false); break; } }
		}
	}
	with (obAbsoluteUnit)
	{
		if pController == obPlayer1 { continue; }
		var _c = scHexCol(x), _r = scHexRow(x, y);
		var _beh = "guard", _path = "", _entry = undefined;
		for (var i = 0; i < array_length(_l.units); i++)
		{
			var _e = _l.units[i];
			if _e.at[0] == _c && _e.at[1] == _r
			{
				_beh = _e.behaviour;
				_entry = _e;
				if variable_struct_exists(_e, "path") { _path = _e.path; }
			}
		}
		scCampaignAdopt(id, _beh, _path);
		if is_struct(_entry)
		{
			if variable_struct_exists(_entry, "watch") { aiWatch = _entry.watch; }
			if variable_struct_exists(_entry, "radius") { aiRadius = _entry.radius; }
			if variable_struct_exists(_entry, "stay") { aiStay = _entry.stay; }
			if variable_struct_exists(_entry, "huntOnSight") { aiHuntOnSight = _entry.huntOnSight; }
			if variable_struct_exists(_entry, "tend") { aiTend = _entry.tend; }
			if variable_struct_exists(_entry, "script") { aiScript = _entry.script; }
			if variable_struct_exists(_entry, "hv") { BHV = _entry.hv; HV = _entry.hv; } //starts hurt
			if variable_struct_exists(_entry, "up") && _entry.up == true { scCampaignUpgrade(id); } //starts upgraded
			if variable_struct_exists(_entry, "rock") { aiRock = _entry.rock; } //H10: holds the rock until relieved
			if variable_struct_exists(_entry, "sentry") { aiSentry = _entry.sentry; } //H1: holds the watch until relieved
			if variable_struct_exists(_entry, "block") { aiBlock = _entry.block; } //H2: blocks in front of the buildings
		}
	}
	scCampaignGarrison(_l); //(after the loop above, which hands every other unit to the enemy)
}

/// Spawn this enemy turn's units, if the spawner still stands. Returns the new units.
function scCampaignSpawn(_l)
{
	var _hutWaves = variable_struct_exists(_l, "hutWaves") && _l.hutWaves == true;
	if !_hutWaves && (!variable_struct_exists(_l, "spawns") || array_length(_l.spawns) == 0) { return []; }
	var _b = noone; //no spawner: units march in on the hexes the spawns name (H6)
	if variable_struct_exists(_l, "spawner")
	{
		if !instance_exists(_l.spawner) { return []; }
		_b = instance_find(_l.spawner, 0);
		if variable_instance_exists(_b, "dead") && _b.dead == true { return []; }
	}
	var _turn;
	if !_hutWaves { _turn = _l.spawns[obGameMaster.campTurn mod array_length(_l.spawns)]; }
	else if variable_struct_exists(_l, "hutWaveKind") && _l.hutWaveKind == "base" { _turn = scCampaignBaseWave(_l); } //H10
	else { _turn = scCampaignHutWave(_l); } //H9: the furthest hut sends them
	//"backlog" levels: units that found no room on an earlier turn come first
	var _backlog = variable_struct_exists(_l, "backlog") && _l.backlog == true;
	if _backlog
	{
		if !variable_instance_exists(obGameMaster, "campBacklog") { obGameMaster.campBacklog = []; } //older saves
		_turn = array_concat(obGameMaster.campBacklog, _turn);
		obGameMaster.campBacklog = [];
	}
	var _used = [];
	var _spawned = [];
	var _siege = false;
	if variable_struct_exists(_l, "siegeHex")
	{
		var _sx = scHexX(_l.siegeHex[0]), _sy = scHexY(_l.siegeHex[0], _l.siegeHex[1]);
		var _sr = variable_struct_exists(_l, "siegeRadius") ? _l.siegeRadius : 2;
		with (obAbsoluteUnit) { if pController == obPlayer1 && dying == false && scHexDistanceXY(x, y, _sx, _sy) <= _sr { _siege = true; } }
	}
	for (var g = 0; g < array_length(_turn); g++)
	{
		var _opts = _turn[g];
		//H2: an option naming its building (6th entry) only while that building stands
		var _live = [];
		for (var k = 0; k < array_length(_opts); k++)
		{
			var _ob = _opts[k];
			if array_length(_ob) > 5 && (!instance_exists(_ob[5]) || (variable_instance_exists(instance_find(_ob[5], 0), "dead") && instance_find(_ob[5], 0).dead == true)) { continue; }
			array_push(_live, _ob);
		}
		if array_length(_live) == 0 { continue; }
		_opts = _live;
		var _pick = scCampaignSpawnTile(_opts, _used, _b);
		if !is_array(_pick)
		{
			if _backlog { array_push(obGameMaster.campBacklog, _opts); } //next turn
			continue; //no room anywhere near
		}
		var _o = _pick[0];
		var _t = _pick[1];
		var _obj = asset_get_index("ob" + string_replace_all(_o[0], " ", ""));
		if _obj == -1 { continue; }
		var _u = instance_create_depth(_t.x, _t.y, 0, _obj);
		var _how = _o[3];
		if is_array(_how) { _how = _how[scRoll(0, array_length(_how) - 1)]; } //one of several paths
		var _colon = string_pos(":", _how);
		if _how == "rock" { scCampaignRockRelief(_l, _u); } //H10: a fresh Ifrit for the rock
		else if _how == "sentry" { scCampaignSentryRelief(_l, _u); } //H1: a fresh Goblin for the outpost's watch
		else if _colon > 0 { scCampaignAdopt(_u, string_copy(_how, 1, _colon - 1), string_delete(_how, 1, _colon)); } //"wave:midN"
		else if _how == "guard" || _how == "hunt" || _how == "pair" || _how == "leash" || _how == "support" || _how == "ambush" { scCampaignAdopt(_u, _how, ""); }
		else { scCampaignAdopt(_u, "path", _how); }
		if _siege && _u.flying != true && _u.healer != true
		{
			//Your units are at the gate: hold it instead
			_u.aiBehaviour = "leash"; _u.aiWatch = _l.siegeHex; _u.aiRadius = 1;
		}
		if array_length(_o) > 4 && _o[4] == "up" { scCampaignUpgrade(_u); }
		if variable_struct_exists(_l, "marchIn") && _l.marchIn == true { _u.moves = _u.maxMoves; } //H6: straight into the march
		_u.visible = false; //until the fog update says otherwise
		array_push(_used, _t);
		array_push(_spawned, _u);
	}
	return _spawned;
}

/// A spawn marked "up": the unit comes upgraded, as if its side had bought the upgrade
/// (higher minimum damage, the upgraded sprites and the upgrade's ability).
function scCampaignUpgrade(_u)
{
	static _ability = { Skeleton: "recycle", Zombie: "undying", Ghost: "undying", Necromancer: "cripple", Darkrider: "cripple",
		Archer: "armored", Swordsman: "armored", Monk: "armored", Paladin: "healer", //(Empire: H7's squad)
		Imp: "frenzy", Minion: "armored", Darkhound: "wound", Gog: "frenzy", Daemon: "frenzy", Ifrit: "wound" }; //(Demon Horde: H8)
	_u.upTrig = true;
	var _a = _ability[$ _u.name];
	if !is_undefined(_a) { variable_instance_set(_u, _a, true); }
	//The upgrades that aren't a plain flag (as in each unit's Step)
	switch (_u.name)
	{
		case "Pikeman": case "Fiend": _u.doubleStrike = true; break; //(the caller hands out the extra attack)
		case "Cavalier": case "Griffin": _u.maxMoves += 1; break;
	}
}

/// Where a spawn goes: [option, tile] for the first option whose hex is free; if
/// they're all taken, the free hex nearest the first option's hex (at most 2 hexes
/// from it, and at most 3 from the spawner) that the unit can stand on, using the
/// first option's unit and orders. undefined if there's no room.
function scCampaignSpawnTile(_opts, _used, _spawner)
{
	for (var i = 0; i < array_length(_opts); i++)
	{
		var _o = _opts[i];
		var _t = scHexTileAt(_o[1], _o[2]);
		if _t == noone || _t.occupied == true || _t.occupier != noone { continue; }
		if array_contains(_used, _t) { continue; } //taken by this turn's spawn
		return [_o, _t];
	}
	//Backup: the nearest free hex around the first option
	var _o = _opts[0];
	var _tab = scUnitStats();
	var _st = _tab[$ _o[0]];
	var _fly = is_struct(_st) && _st.flying == true;
	var _ox = scHexX(_o[1]), _oy = scHexY(_o[1], _o[2]);
	var _best = noone, _bestS = 999;
	for (var c = _o[1] - 2; c <= _o[1] + 2; c++)
	{
		for (var r = _o[2] - 3; r <= _o[2] + 3; r++)
		{
			var _t = scHexTileAt(c, r);
			if _t == noone || _t.occupied == true || _t.occupier != noone || array_contains(_used, _t) { continue; }
			if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
			if !_fly && variable_instance_exists(_t, "passable") && _t.passable != true && _t.passable != "true" { continue; }
			var _d = scHexDistanceXY(_t.x, _t.y, _ox, _oy);
			var _ds = (_spawner == noone) ? 0 : scHexDistance(_t, _spawner);
			if _d < 1 || _d > 2 || _ds > 3 { continue; }
			var _sc = _d * 10 + _ds; //nearest the hex it should have used, then the building
			if _sc < _bestS { _bestS = _sc; _best = _t; }
		}
	}
	return (_best == noone) ? undefined : [_o, _best];
}

/// "wave" units wait at their building until a "hunt" unit spawns to lead them, or
/// they have waited waveWait enemy turns; then they walk their path. Runs once at
/// the start of each enemy turn, after the spawns (_new: this turn's spawns).
function scCampaignWaves(_l, _new)
{
	var _lead = false;
	for (var i = 0; i < array_length(_new); i++) { if _new[i].aiBehaviour == "hunt" { _lead = true; } }
	var _wait = variable_struct_exists(_l, "waveWait") ? _l.waveWait : 2;
	with (obAbsoluteUnit)
	{
		if pController != obPlayer2 || dying == true || !variable_instance_exists(id, "aiBehaviour") || aiBehaviour != "wave" { continue; }
		if array_contains(_new, id) && !_lead { continue; } //just arrived
		aiWaited++;
		if _lead || aiWaited > _wait { aiBehaviour = "path"; aiStep = 0; }
	}
}

/// Move _u one hex towards (_c, _r), at most once per enemy turn (so a unit with two
/// moves still keeps its attack). True if it moved.
function scCampaignStepOnce(_u, _c, _r, _map)
{
	if _u.moves < 1 || _u.moving == true { return false; }
	if variable_instance_exists(_u, "aiStepped") && _u.aiStepped == obGameMaster.campTurn { return false; }
	var _step = scCampaignStepTo(_u, _c, _r, _map);
	if !is_array(_step) { return false; }
	if scAiTry({ type: "move", seat: 1, unit: _u.uid, col: _step[0], row: _step[1] })
	{
		_u.aiStepped = obGameMaster.campTurn;
		return true;
	}
	return false;
}

/// The nearest of _list to _u (noone if empty), and only within _max hexes.
function scCampaignNearest(_u, _list, _max)
{
	var _best = noone, _bestD = _max + 1;
	for (var i = 0; i < array_length(_list); i++)
	{
		var _d = scHexDistance(_u, _list[i]);
		if _d < _bestD { _bestD = _d; _best = _list[i]; }
	}
	return _best;
}

/// True if any of _ctx's visible foes is next to _u.
function scCampaignEngaged(_ctx, _u)
{
	for (var i = 0; i < array_length(_ctx.foes); i++) { if scHexDistance(_u, _ctx.foes[i]) <= 1 { return true; } }
	return false;
}

/// A building of the level's defend list is being hit: send waiting units within
/// defendRadius of it at whoever hits it. True if someone moved.
function scCampaignDefendCall(_ctx, _l)
{
	if !variable_struct_exists(_l, "defend") { return false; }
	var _rad = variable_struct_exists(_l, "defendRadius") ? _l.defendRadius : 3;
	static _responders = ["leash", "wave", "pair", "guard"];
	var _blds = scCampaignDefended(_l);
	for (var b = 0; b < array_length(_blds); b++)
	{
		var _bld = _blds[b];
		var _attackers = [];
		for (var i = 0; i < array_length(_ctx.foes); i++)
		{
			var _f = _ctx.foes[i];
			if scHexDistance(_f, _bld) <= scUnitRange(_f) { array_push(_attackers, _f); }
		}
		if scCampaignRespond(_ctx, _attackers, _bld.x, _bld.y, _rad, _responders) { return true; }
	}
	//Hex areas (a gate): anyone within the area's radius of the hex
	if variable_struct_exists(_l, "defendHexes")
	{
		for (var h = 0; h < array_length(_l.defendHexes); h++)
		{
			var _a = _l.defendHexes[h];
			var _ax = scHexX(_a.at[0]), _ay = scHexY(_a.at[0], _a.at[1]);
			var _attackers = [];
			for (var i = 0; i < array_length(_ctx.foes); i++)
			{
				var _f = _ctx.foes[i];
				if scHexDistanceXY(_f.x, _f.y, _ax, _ay) <= _a.radius { array_push(_attackers, _f); }
			}
			if array_length(_attackers) > 0 && scCampaignRespond(_ctx, _attackers, _ax, _ay, _rad, ["wave", "pair"]) { return true; }
		}
	}
	return false;
}

/// Send one free unit (behaviour in _who, within _rad of (_x, _y), not already
/// fighting) a step towards the nearest of _attackers. True if one moved.
function scCampaignRespond(_ctx, _attackers, _x, _y, _rad, _who)
{
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if !variable_instance_exists(_u, "aiBehaviour") || !array_contains(_who, _u.aiBehaviour) { continue; }
		if _u.aiBehaviour == "guard" && _u.ranged == true { continue; } //archers hold their posts
		if scHexDistanceXY(_u.x, _u.y, _x, _y) > _rad || scCampaignEngaged(_ctx, _u) { continue; }
		var _t = scCampaignNearest(_u, _attackers, 99);
		if _t != noone && scCampaignStepOnce(_u, scHexCol(_t.x), scHexRow(_t.x, _t.y), _ctx.map) { return true; }
	}
	return false;
}

/// The nearest foe that could reach a hex next to _bld within two turns (noone).
function scCampaignThreat(_ctx, _bld)
{
	var _threat = noone, _threatD = 999;
	for (var i = 0; i < array_length(_ctx.foes); i++)
	{
		var _f = _ctx.foes[i];
		var _d = scHexDistance(_f, _bld);
		if _d <= 1 + 2 * max(1, _f.maxMoves) && _d < _threatD { _threatD = _d; _threat = _f; }
	}
	return _threat;
}

/// Units standing next to a building of the defend list while it's threatened hold
/// that hex (they still attack, but don't walk off and leave a gap). Takes them out
/// of _ctx.mine for the rest of the action.
function scCampaignHold(_ctx, _l)
{
	if !variable_struct_exists(_l, "defend") { return; }
	var _blds = scCampaignDefended(_l);
	var _free = [];
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		var _hold = false;
		for (var b = 0; b < array_length(_blds) && !_hold; b++)
		{
			var _bld = _blds[b];
			if scHexDistance(_u, _bld) <= 1 && scCampaignThreat(_ctx, _bld) != noone { _hold = true; }
		}
		if !_hold { array_push(_free, _u); }
	}
	_ctx.mine = _free;
}

/// Your units are closing in on a building of the level's defend list: free units
/// near it step into the empty hexes next to it (nearest your units first), so there
/// is nowhere to hit it from. True if someone moved.
function scCampaignPlug(_ctx, _l)
{
	if !variable_struct_exists(_l, "defend") { return false; }
	static _who = ["pair", "wave", "guard", "leash", "raid", "path", "hunt"];
	var _blds = scCampaignDefended(_l);
	for (var b = 0; b < array_length(_blds); b++)
	{
		var _bld = _blds[b];
		var _threat = scCampaignThreat(_ctx, _bld);
		if _threat == noone { continue; }
		//The empty hexes next to it
		var _bc = scHexCol(_bld.x), _br = scHexRow(_bld.x, _bld.y);
		var _adj = scAiNeighbours(_bc, _br, _ctx.map);
		var _holes = [];
		for (var a = 0; a < array_length(_adj); a++)
		{
			var _t = _adj[a];
			if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _threat) { continue; } //only gaps the foe can use
			if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
			array_push(_holes, _t);
		}
		if array_length(_holes) == 0 { continue; }
		//Fill the hole nearest the threat first, with a free unit within 2 hexes of it
		array_sort(_holes, method({ th: _threat }, function(_a, _b) { return scHexDistance(_a, th) - scHexDistance(_b, th); }));
		for (var h = 0; h < array_length(_holes); h++)
		{
			var _hole = _holes[h];
			var _best = noone, _bestD = 3;
			for (var i = 0; i < array_length(_ctx.mine); i++)
			{
				var _u = _ctx.mine[i];
				if !variable_instance_exists(_u, "aiBehaviour") || !array_contains(_who, _u.aiBehaviour) { continue; }
				if _u.ranged == true || _u.healer == true { continue; } //they can't block a melee hit
				if _u.aiBehaviour == "raid" && _u.aiPath == "back" { continue; } //H10: the relieved Ifrit keeps to its raid
				if _u.moves < 1 || scHexDistance(_u, _bld) <= 1 || scCampaignEngaged(_ctx, _u) { continue; }
				if !scTileWalkable(_hole, _u) { continue; }
				if scAiSpirit(_u) && !scAiForestTile(_hole) { continue; } //Spirit of the Forest: it would die there
				var _d = scHexDistance(_u, _hole);
				if _d < _bestD { _bestD = _d; _best = _u; }
			}
			if _best != noone && scCampaignStepOnce(_best, scHexCol(_hole.x), scHexRow(_hole.x, _hole.y), _ctx.map) { return true; }
		}
	}
	return false;
}

/// "leash": go at a foe within leashRadius of the post, else walk back to it.
function scCampaignLeash(_ctx, _l, _u)
{
	var _rad = variable_struct_exists(_l, "leashRadius") ? _l.leashRadius : 3;
	if variable_instance_exists(_u, "aiRadius") && _u.aiRadius > 0 { _rad = _u.aiRadius; }
	var _home = _u.aiHome;
	//Badly hurt: step back to a healer
	if _u.HV <= max(1, _u.MHV / 3) && _u.MHV > 1
	{
		var _healers = [];
		for (var i = 0; i < array_length(_ctx.mine); i++) { if _ctx.mine[i].healer == true && _ctx.mine[i] != _u { array_push(_healers, _ctx.mine[i]); } }
		var _h = scCampaignNearest(_u, _healers, 6);
		if _h != noone
		{
			if scHexDistance(_u, _h) <= 1 { return false; }
			return scCampaignStepOnce(_u, scHexCol(_h.x), scHexRow(_h.x, _h.y), _ctx.map);
		}
	}
	var _watch = _home;
	if variable_instance_exists(_u, "aiWatch") && is_array(_u.aiWatch) { _watch = _u.aiWatch; }
	var _hx = scHexX(_watch[0]), _hy = scHexY(_watch[0], _watch[1]);
	var _best = noone, _bestD = 999;
	for (var i = 0; i < array_length(_ctx.targets); i++)
	{
		var _f = _ctx.targets[i];
		if scHexDistanceXY(_f.x, _f.y, _hx, _hy) > _rad { continue; }
		var _d = scHexDistance(_u, _f);
		if _f == _ctx.prioritySeen { _d -= 10; } //the priority unit first
		if _d < _bestD { _bestD = _d; _best = _f; }
	}
	if _best != noone
	{
		if scHexDistance(_u, _best) <= 1 { return false; } //already on it: the attack step handles it
		return scCampaignStepOnce(_u, scHexCol(_best.x), scHexRow(_best.x, _best.y), _ctx.map);
	}
	return scCampaignStepOnce(_u, _home[0], _home[1], _ctx.map);
}

/// "sortie": out of its post, hit something worth hitting, back in (see the list at
/// the top). One action per call: the attack itself is scAiBestAttack's, which runs
/// first each time. True if it moved.
function scCampaignSortie(_ctx, _u)
{
	if _u.moves < 1 || _u.moving == true { return false; }
	var _home = _u.aiHome;
	var _c0 = scHexCol(_u.x), _r0 = scHexRow(_u.x, _u.y);
	if _c0 != _home[0] || _r0 != _home[1]
	{
		//Out: back to the post (its attack is spent, or there was nothing left to hit)
		var _step = scCampaignStepTo(_u, _home[0], _home[1], _ctx.map);
		return is_array(_step) && scAiTry({ type: "move", seat: 1, unit: _u.uid, col: _step[0], row: _step[1] });
	}
	if _u.attacks < 1 || scCampaignEngaged(_ctx, _u) { return false; } //something is next to it: scAiBestAttack hits it from the post
	var _back = (_u.moves >= 2); //can it make it back this turn?
	var _safe = _back;
	if !_back
	{
		//One move only (slowed): safe to go if no foe could walk onto the post before it returns
		_safe = true;
		for (var i = 0; i < array_length(_ctx.foes); i++)
		{
			var _f = _ctx.foes[i];
			if _f.ranged != true && scHexDistance(_f, _u) <= _f.maxMoves { _safe = false; break; }
		}
	}
	var _bestTile = noone, _bestS = scCampaignAttackBar(); //(scAiBestAttack's bar)
	var _adj = scAiNeighbours(_c0, _r0, _ctx.map);
	for (var a = 0; a < array_length(_adj); a++)
	{
		var _t = _adj[a];
		if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
		if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
		for (var j = 0; j < array_length(_ctx.targets); j++)
		{
			var _f = _ctx.targets[j];
			if scHexDistanceXY(_t.x, _t.y, _f.x, _f.y) > 1 { continue; }
			var _kill = scAiKillChance(_u, _f, _f.HV);
			if !_safe && _kill < 0.5 { continue; } //the post would be open to a foe: only for a likely kill
			var _s = scAiAttackScore(_u, _f);
			if _f == _ctx.prioritySeen { _s += 3; } //Ryelius first
			if _t.terrain == "hills" || _t.terrain == "forhills" { _s += 0.2; } //strike from the high ground
			if _s > _bestS { _bestS = _s; _bestTile = _t; }
		}
	}
	if _bestTile == noone { return false; }
	return scAiTry({ type: "move", seat: 1, unit: _u.uid, col: scHexCol(_bestTile.x), row: scHexRow(_bestTile.x, _bestTile.y) });
}

/// "support": stay one hex behind the push (next to the most hurt friend, else the
/// friend furthest forward), on the side away from the foe; else go home.
function scCampaignSupport(_ctx, _u)
{
	var _follow = noone, _bestNeed = 0;
	var _stay = variable_instance_exists(_u, "aiStay") && _u.aiStay == true;
	var _hx = scHexX(_u.aiHome[0]), _hy = scHexY(_u.aiHome[0], _u.aiHome[1]);
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _f = _ctx.mine[i];
		if _f == _u || _f.HV >= _f.MHV || scHexDistance(_u, _f) > 4 { continue; }
		if variable_instance_exists(_u, "aiTend") && _u.aiTend > 0 && scHexDistanceXY(_f.x, _f.y, _hx, _hy) > _u.aiTend { continue; } //only tends its post
		var _need = _f.MHV - _f.HV;
		if _need > _bestNeed { _bestNeed = _need; _follow = _f; }
	}
	if _follow == noone && _ctx.foeBase != noone && !_stay
	{
		//The friend on the move closest to your base
		var _bestD = 999;
		for (var i = 0; i < array_length(_ctx.mine); i++)
		{
			var _f = _ctx.mine[i];
			if _f == _u || !variable_instance_exists(_f, "aiBehaviour") { continue; }
			if _f.aiBehaviour != "path" && _f.aiBehaviour != "hunt" && _f.aiBehaviour != "raid" { continue; }
			if _f.flying == true { continue; } //can't keep up with flyers
			var _d = scHexDistance(_f, _ctx.foeBase);
			if _d < _bestD { _bestD = _d; _follow = _f; }
		}
	}
	if _follow == noone { return scCampaignStepOnce(_u, _u.aiHome[0], _u.aiHome[1], _ctx.map); }
	if scHexDistance(_u, _follow) <= 1 { return false; }
	//The free hex next to _follow that is furthest from the foe
	var _adj = scAiNeighbours(scHexCol(_follow.x), scHexRow(_follow.x, _follow.y), _ctx.map);
	var _spot = noone, _spotScore = -999;
	for (var a = 0; a < array_length(_adj); a++)
	{
		var _t = _adj[a];
		if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
		if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
		var _foe = scCampaignNearest(_t, _ctx.foes, 99);
		var _sc = (_foe == noone ? 5 : min(5, scHexDistance(_t, _foe))) * 2 - scHexDistance(_u, _t);
		if _sc > _spotScore { _spotScore = _sc; _spot = _t; }
	}
	if _spot == noone { return false; }
	return scCampaignStepOnce(_u, scHexCol(_spot.x), scHexRow(_spot.x, _spot.y), _ctx.map);
}

/// "ambush": wait until one of your units comes within the radius (2), then go at
/// it (the priority unit first) and hunt from then on. True if it moved.
function scCampaignAmbush(_ctx, _u)
{
	var _rad = (variable_instance_exists(_u, "aiRadius") && _u.aiRadius > 0) ? _u.aiRadius : 2;
	var _best = noone, _bestD = 999;
	for (var i = 0; i < array_length(_ctx.targets); i++)
	{
		var _f = _ctx.targets[i];
		var _d = scHexDistance(_u, _f);
		if _d > _rad { continue; }
		if _f == _ctx.prioritySeen { _d -= 10; }
		if _d < _bestD { _bestD = _d; _best = _f; }
	}
	if _best == noone { return false; }
	_u.aiBehaviour = "hunt"; //sprung
	if scHexDistance(_u, _best) <= 1 { return false; }
	return scCampaignStepOnce(_u, scHexCol(_best.x), scHexRow(_best.x, _best.y), _ctx.map);
}

/// "raid": a soft target within 2 hexes (a ranged unit, a wounded unit, or your
/// base with none of your units next to it). True if it moved at one.
function scCampaignRaid(_ctx, _u)
{
	var _best = noone, _bestS = 0;
	for (var i = 0; i < array_length(_ctx.targets); i++)
	{
		var _f = _ctx.targets[i];
		var _d = scHexDistance(_u, _f);
		if _d > 2 || _d <= 1 { continue; }
		var _s = (_f.ranged == true ? 2 : 0) + (_f.HV < _f.MHV ? 2 : 0) + (_f.healer == true ? 1 : 0);
		if _s > _bestS { _bestS = _s; _best = _f; }
	}
	var _base = _ctx.foeBase;
	if _best == noone && _base != noone && scHexDistance(_u, _base) == 2
	{
		var _guarded = false;
		for (var i = 0; i < array_length(_ctx.foes); i++) { if scHexDistance(_ctx.foes[i], _base) <= 1 { _guarded = true; } }
		if !_guarded { _best = _base; }
	}
	if _best == noone { return false; }
	return scCampaignStepOnce(_u, scHexCol(_best.x), scHexRow(_best.x, _best.y), _ctx.map);
}

/// Called every step by obGameMaster: play the enemy turn.
function scCampaignStep()
{
	if !scCampaignActive() || scMatchEnded() { return; }
	if !scAiReady(obPlayer2, false) { return; }
	var _gm = obGameMaster;
	if _gm.aiFresh
	{
		//First action of the turn: buildings spawn
		_gm.aiFresh = false;
		var _new = scCampaignSpawn(scCampaignLevel());
		scCampaignBodyguards(scCampaignLevel()); //H8: Pit Brutes to Gorg's side
		scCampaignSentryTick(scCampaignLevel()); //H1: a waiting Goblin takes over the watch
		scCampaignEmerge(scCampaignLevel()); //H4: the Mega Wurm bursts out
		scCampaignPairUp(scCampaignLevel());
		scCampaignWaves(scCampaignLevel(), _new);
		_gm.campTurn++;
		_gm.aiWait = 15;
		return;
	}
	if scCampaignAct() { _gm.aiWait = 15; _gm.aiSettle = 0; _gm.aiSettleBusy = 0; _gm.aiGap = 0; return; }
	if !scAiBoardSettled() { return; } //nothing left to do: let the board settle first
	//A survival level: that was the last enemy turn, you held
	var _left = scCampaignTurnsLeft();
	if !is_undefined(_left) && _left <= 0 { scCampaignSurvived(); return; }
	scCommand({ type: "endTurn", seat: 1 });
}

/// One enemy action. True if something was done.
function scCampaignAct()
{
	var _ctx = scAiContext(obPlayer2, 1);
	var _l = scCampaignLevel();
	//The level's priority unit (Ryelius), if one of ours can see it
	_ctx.priority = variable_struct_exists(_l, "priority") ? _l.priority : "";
	_ctx.prioritySeen = noone;
	if _ctx.priority != ""
	{
		for (var i = 0; i < array_length(_ctx.targets); i++) { if _ctx.targets[i].name == _ctx.priority { _ctx.prioritySeen = _ctx.targets[i]; } }
	}
	if _ctx.prioritySeen != noone
	{
		for (var i = 0; i < array_length(_ctx.mine); i++)
		{
			var _u = _ctx.mine[i];
			if variable_instance_exists(_u, "aiHuntOnSight") && _u.aiHuntOnSight == true { _u.aiBehaviour = "hunt"; }
		}
	}
	//Tutorial lessons: scripted orders first; "idle" and "script" units do nothing else
	if scCampaignScript(_ctx) { return true; }
	var _active = [];
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if variable_instance_exists(_u, "aiBehaviour") && (_u.aiBehaviour == "idle" || _u.aiBehaviour == "script") { continue; }
		array_push(_active, _u);
	}
	_ctx.mine = _active;
	//"reckless" levels (H6's horde): any attack beats none, the best one first
	var _reckless = variable_struct_exists(_l, "reckless") && _l.reckless == true;
	if scCampaignTownAttack(_ctx) { return true; } //H6: the town first
	if scCampaignVillageAttack(_ctx) { return true; } //H1: the villages first
	if scAiBestAttack(_ctx, _reckless ? -999 : scCampaignAttackBar()) { return true; }
	if scAiHeal(_ctx) { return true; }
	if scCampaignSentryGuard(_ctx, _l) { return true; } //H1: the watch steps between you and the outpost
	if scCampaignBlock(_ctx, _l) { return true; } //H2: the Raider steps in front of the buildings
	scCampaignHold(_ctx, _l); //from here on, the units holding a gap stay put
	if scCampaignDefendCall(_ctx, _l) { return true; }
	if scCampaignPlug(_ctx, _l) { return true; }
	//Posts and support
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if !variable_instance_exists(_u, "aiBehaviour") || _u.tile == "D" { continue; }
		if !variable_instance_exists(_u, "aiHome") { _u.aiHome = [scHexCol(_u.x), scHexRow(_u.x, _u.y)]; } //older saves
		if _u.aiBehaviour == "sortie" && scCampaignSortie(_ctx, _u) { return true; }
		if _u.aiBehaviour == "hold" && scCampaignToPost(_ctx, _u) { return true; } //H8: a Pit Brute off its post
		if _u.aiBehaviour == "leash" && scCampaignLeash(_ctx, _l, _u) { return true; }
		if _u.aiBehaviour == "support" && scCampaignSupport(_ctx, _u) { return true; }
		if _u.aiBehaviour == "raid" && scCampaignRaid(_ctx, _u) { return true; }
		if _u.aiBehaviour == "ambush" && scCampaignAmbush(_ctx, _u) { return true; }
	}
	//Path walkers (and raiders on their way): one hex towards their next waypoint
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if !variable_instance_exists(_u, "aiBehaviour") || (_u.aiBehaviour != "path" && _u.aiBehaviour != "raid") { continue; }
		if _u.moves < 1 || _u.moving == true { continue; }
		var _path = _l.paths[$ _u.aiPath];
		if is_undefined(_path) { continue; }
		//Skip waypoints already reached
		var _c = scHexCol(_u.x), _r = scHexRow(_u.x, _u.y);
		for (var k = 0; k < array_length(_path); k++)
		{
			if _path[k][0] == _c && _path[k][1] == _r { _u.aiStep = max(_u.aiStep, k + 1); }
		}
		var _goal;
		if _u.aiStep >= array_length(_path)
		{
			//At the end: it just hits what it reaches. A path to the town (any but the
			//"around" ones) ends next to it; if that hex was taken, it finds another.
			if string_pos("around", _u.aiPath) == 1 { continue; }
			_goal = scCampaignTownGoal(_u, _ctx.map);
			if is_undefined(_goal) { continue; }
		}
		else { _goal = _path[_u.aiStep]; }
		var _step = scCampaignStepTo(_u, _goal[0], _goal[1], _ctx.map);
		if is_array(_step) && scAiTry({ type: "move", seat: 1, unit: _u.uid, col: _step[0], row: _step[1] }) { return true; }
	}
	//Hunters: the bot's move scoring
	var _hunters = [];
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if variable_instance_exists(_u, "aiBehaviour") && _u.aiBehaviour == "hunt" { array_push(_hunters, _u); }
	}
	if array_length(_hunters) > 0
	{
		var _allMine = _ctx.mine;
		_ctx.mode = "attack";
		_ctx.mine = _hunters;
		//Go for the weakest, most isolated unit in sight (else the base)
		var _prey = noone, _preyS = -999;
		for (var i = 0; i < array_length(_ctx.targets); i++)
		{
			var _f = _ctx.targets[i];
			var _friends = 0;
			for (var j = 0; j < array_length(_ctx.foes); j++) { if _ctx.foes[j] != _f && scHexDistance(_ctx.foes[j], _f) <= 2 { _friends++; } }
			var _sc = -_f.HV - _friends * 2;
			if _sc > _preyS { _preyS = _sc; _prey = _f; }
		}
		if _ctx.prioritySeen != noone { _prey = _ctx.prioritySeen; } //Ryelius first
		if _prey == noone && _ctx.objective == noone
		{
			//Squad levels have no base to march on: the nearest of your units, seen or not
			var _bd = 999;
			with (obAbsoluteUnit)
			{
				if pController != obPlayer1 || dying == true { continue; }
				var _d = scHexDistance(id, _hunters[0]);
				if _d < _bd { _bd = _d; _prey = id; }
			}
		}
		if _prey != noone { _ctx.objective = _prey; }
		if _ctx.objective != noone && scAiBestMove(_ctx) { return true; } //(nobody left to hunt: nothing to do)
		_ctx.mine = _allMine;
	}
	if scCampaignMakeSpace(_ctx, _l) { return true; }
	return false;
}

/// Last thing in the enemy turn: units waiting at their building ("pair", "wave")
/// that stand on a spawn hex step off it, onto a free hex next to them that isn't a
/// spawn hex or on any path, so next turn's spawn and the units walking out aren't
/// blocked. True if one moved.
function scCampaignMakeSpace(_ctx, _l)
{
	if !variable_struct_exists(_l, "spawns") { return false; }
	var _spawnHex = {}, _pathHex = {};
	for (var a = 0; a < array_length(_l.spawns); a++)
	{
		for (var g = 0; g < array_length(_l.spawns[a]); g++)
		{
			var _opts = _l.spawns[a][g];
			for (var i = 0; i < array_length(_opts); i++) { _spawnHex[$ string(_opts[i][1]) + "," + string(_opts[i][2])] = true; }
		}
	}
	var _names = variable_struct_exists(_l, "paths") ? variable_struct_get_names(_l.paths) : []; //(H2 has no paths: its orcs hunt)
	for (var p = 0; p < array_length(_names); p++)
	{
		var _path = _l.paths[$ _names[p]];
		for (var k = 0; k < array_length(_path); k++) { _pathHex[$ string(_path[k][0]) + "," + string(_path[k][1])] = true; }
	}
	for (var i = 0; i < array_length(_ctx.mine); i++)
	{
		var _u = _ctx.mine[i];
		if !variable_instance_exists(_u, "aiBehaviour") || (_u.aiBehaviour != "pair" && _u.aiBehaviour != "wave") { continue; }
		if _u.moves < 1 || _u.moving == true || scCampaignEngaged(_ctx, _u) { continue; }
		var _c = scHexCol(_u.x), _r = scHexRow(_u.x, _u.y);
		if !variable_struct_exists(_spawnHex, string(_c) + "," + string(_r)) { continue; }
		var _adj = scAiNeighbours(_c, _r, _ctx.map);
		for (var a = 0; a < array_length(_adj); a++)
		{
			var _t = _adj[a];
			var _key = string(scHexCol(_t.x)) + "," + string(scHexRow(_t.x, _t.y));
			if variable_struct_exists(_spawnHex, _key) || variable_struct_exists(_pathHex, _key) { continue; }
			if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
			if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
			if scAiSpirit(_u) && !scAiForestTile(_t) { continue; } //Spirit of the Forest: it would die there
			if scAiTry({ type: "move", seat: 1, unit: _u.uid, col: scHexCol(_t.x), row: scHexRow(_t.x, _t.y) }) { return true; }
		}
	}
	return false;
}

/// First hex [col, row] of the shortest walk from _u to hex (_gc, _gr), over empty
/// tiles it can stand on (and not into deploy zones); undefined if there's no way
/// or it's already there. If the goal itself is taken, it heads for the closest
/// reachable tile instead. A Spirit of the Forest only walks through forest (it
/// would die anywhere else), so it gets as close as the forest lets it, then waits.
function scCampaignStepTo(_u, _gc, _gr, _map)
{
	var _c0 = scHexCol(_u.x), _r0 = scHexRow(_u.x, _u.y);
	var _spirit = scAiSpirit(_u);
	if _c0 == _gc && _r0 == _gr { return undefined; }
	var _gx = scHexX(_gc), _gy = scHexY(_gc, _gr);
	var _bestD = scHexDistanceXY(_u.x, _u.y, _gx, _gy), _bestFirst = undefined, _bestSteps = 0;
	var _seen = {};
	_seen[$ string(_c0) + "," + string(_r0)] = true;
	var _queue = [[_c0, _r0, undefined, 0]];
	var _head = 0;
	while (_head < array_length(_queue) && _head < 400)
	{
		var _n = _queue[_head]; _head++;
		var _adj = scAiNeighbours(_n[0], _n[1], _map);
		for (var a = 0; a < array_length(_adj); a++)
		{
			var _t = _adj[a];
			var _c = scHexCol(_t.x), _r = scHexRow(_t.x, _t.y);
			var _key = string(_c) + "," + string(_r);
			if variable_struct_exists(_seen, _key) { continue; }
			_seen[$ _key] = true;
			if _t.occupied == true || _t.occupier != noone || !scTileWalkable(_t, _u) { continue; }
			if scIsDeployTile(_t, 0) || scIsDeployTile(_t, 1) { continue; }
			if _spirit && !scAiForestTile(_t) { continue; }
			var _first = is_undefined(_n[2]) ? [_c, _r] : _n[2];
			var _steps = _n[3] + 1;
			var _d = scHexDistanceXY(_t.x, _t.y, _gx, _gy);
			if _d < _bestD || (_d == _bestD && !is_undefined(_bestFirst) && _steps < _bestSteps)
			{
				_bestD = _d; _bestFirst = _first; _bestSteps = _steps;
			}
			if _d == 0 { return _first; }
			array_push(_queue, [_c, _r, _first, _steps]);
		}
	}
	return _bestFirst;
}

/// A campaign building's health (villages, outposts, huts, bases): one heart with the
/// number on it, like a unit's (the old row of pips spilled over the next hexes).
/// White, as a unit's is when hurt. Call from the building's Draw: bottom right of its
/// hex, where a unit shows its health (x + 15, y + 35).
function scBuildingHealthDraw()
{
	var _x = x + 15, _y = y + 35;
	draw_sprite(spHealthIcon, 0, _x, _y);
	var _font = draw_get_font();
	draw_set_font(fnAudioButtons2); //(the units' font)
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
	scDrawText(_x, _y - 10, max(0, HV));
	draw_set_color(c_white);
	draw_set_font(_font);
}