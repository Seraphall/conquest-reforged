/// Text shown to the player, by key, in English and Brazilian Portuguese.
/// New lines go here instead of draw_text calls spread through Draw events.
/// Only English and Brazilian Portuguese are official: a line whose pt is ""
/// (not translated yet) shows the English. Never machine-translate a line.

/// The text for _key in the game's language (the key itself if there's no such line).
function scText(_key)
{
	var _t = scTextTable();
	var _e = _t[$ _key];
	if is_undefined(_e) { return _key; }
	if obGameMaster.lang == "brazilian" && _e.pt != "" { return _e.pt; }
	return _e.en;
}

/// key: { en, pt }
function scTextTable()
{
	static _t = undefined;
	if !is_undefined(_t) { return _t; }
	_t = {};
	//Title screen
	_t[$ "title.tutorial"] = { en: "Tutorial", pt: "" };
	_t[$ "title.new"] = { en: "New?", pt: "" };
	_t[$ "title.startHere"] = { en: "Start here!", pt: "" };

	//Tutorial coach panel
	_t[$ "tut.next"] = { en: "Next", pt: "" };
	_t[$ "tut.finish"] = { en: "Finish", pt: "" };
	_t[$ "tut.restart"] = { en: "Restart", pt: "" };
	_t[$ "tut.skip"] = { en: "Skip", pt: "" };
	_t[$ "tut.exit"] = { en: "Exit", pt: "" };

	//Lesson 1: First Steps
	_t[$ "tut1.title"] = { en: "Lesson 1: First Steps", pt: "" };
	_t[$ "tut1.goal"] = { en: "That is the enemy base. Each heart above it is 1 HV (health). Bring its HV to 0 and the battle is won.", pt: "" };
	_t[$ "tut1.select"] = { en: "This Pikeman is yours. Click it to select it.", pt: "" };
	_t[$ "tut1.arrows"] = { en: "The arrow over it shows it's selected.", pt: "" };
	_t[$ "tut1.moveA"] = { en: "The boot means it can still move. Click tile A.", pt: "" };
	_t[$ "tut1.endTurn"] = { en: "Each unit gets one move and one attack a turn. It has used its move, so end your turn.", pt: "" };
	_t[$ "tut1.enemyTurn"] = { en: "The enemy takes its turn now. Then it's yours again.", pt: "" };
	_t[$ "tut1.moveB"] = { en: "Keep going: move to B, then end your turn.", pt: "" };
	_t[$ "tut1.attack"] = { en: "Move to C. The green arrow means the Pikeman can still attack. Click the enemy base to do so.", pt: "" };
	_t[$ "tut1.damage"] = { en: "A hit deals from the unit's Tier up to its AV. A Pikeman is Tier 1 with AV 2, so it deals 1 to 2 damage.", pt: "" };
	_t[$ "tut1.again"] = { en: "The base still stands. End your turn, then strike it again.", pt: "" };
	_t[$ "tut1.won"] = { en: "The enemy base has fallen. Every battle is won this way: bring the enemy base to 0 HV.", pt: "" };

	//Tutorial coach panel (shared)
	_t[$ "tut.enemyTurn"] = { en: "The enemy takes its turn now. Then it's yours again.", pt: "" };
	_t[$ "tut.ok"] = { en: "OK", pt: "" };

	//Lesson 2: Calling Reinforcements
	_t[$ "tut2.title"] = { en: "Lesson 2: Calling Reinforcements", pt: "" };
	_t[$ "tut2.energy"] = { en: "These pips are your Energy. Your Max goes up by 1 each turn, up to 10. Each turn you also gain 5 Energy, but never more than your Max.", pt: "" };
	_t[$ "tut2.building"] = { en: "Units come from your buildings. Click the Tier 1 building.", pt: "" };
	_t[$ "tut2.pick"] = { en: "Tier 1 units cost 1 Energy, Tier 2 cost 3, Tier 3 cost 5. Pick the Swordsman.", pt: "" };
	_t[$ "tut2.deploy"] = { en: "Place it in your Deployment Zone, on the glowing tile.", pt: "" };
	_t[$ "tut2.endTurn"] = { en: "Units can't move or attack on the turn they're deployed. End your turn.", pt: "" };
	_t[$ "tut2.redeploy"] = { en: "Your Swordsman is stuck: only the tiles directly behind the barriers lead out. Inside your Deployment Zone you can move a unit to any other deployment tile for free. Select it, then click A.", pt: "" };
	_t[$ "tut2.out"] = { en: "Now walk out to B. In your Deployment Zone, enemies can't attack your units. Melee units can attack out of it, but ranged units can't shoot, healers can't heal, and no unit there can be named Commander.", pt: "" };
	_t[$ "tut2.spend"] = { en: "You have 2 Energy. Until your 5th turn you refill to your Max every turn, so Energy you don't spend is wasted. Deploy two more Tier 1 units on the glowing tiles, then end your turn.", pt: "" };
	_t[$ "tut2.tier2"] = { en: "3 Energy: enough for Tier 2. Click the Tier 2 building, pick the Cavalier and deploy it on the glowing tile.", pt: "" };
	_t[$ "tut2.fast"] = { en: "Cavaliers are Fast: they can move on the turn they're deployed. Move it out to C.", pt: "" };
	_t[$ "tut2.won"] = { en: "Your army is growing. Spend your Energy wisely.", pt: "" };

	//Lesson 3: Steel Meets Steel
	_t[$ "tut3.title"] = { en: "Lesson 3: Steel Meets Steel", pt: "" };
	_t[$ "tut3.numbers"] = { en: "Your Swordsman is selected, so its stats show: AV on the left is the most damage it can deal, HV on the right is its health. Your units' stats only show while they're selected; an enemy's only show during a fight.", pt: "" };
	_t[$ "tut3.attackA"] = { en: "A hit rolls from the unit's Tier up to its AV. Your Swordsman is Tier 1 with AV 1, so it always deals 1. Attack Goblin A.", pt: "" };
	_t[$ "tut3.struck"] = { en: "Goblin A survived, so it struck back. When melee hits melee, a defender that lives answers with its own AV.", pt: "" };
	_t[$ "tut3.attackB"] = { en: "Goblin B has 1 HV left. Attack it with the Pikeman.", pt: "" };
	_t[$ "tut3.noStrike"] = { en: "No strike back: a unit killed by the attack can't answer. Finishing off hurt enemies is free.", pt: "" };
	_t[$ "tut3.endTurn"] = { en: "End your turn. Next turn, finish Goblin A.", pt: "" };
	_t[$ "tut3.finish"] = { en: "Finish Goblin A with the Swordsman.", pt: "" };
	_t[$ "tut3.won"] = { en: "Hit first where you can win the exchange, and finish what you start.", pt: "" };

	//Lesson 4: Eyes on the Ridge
	_t[$ "tut4.title"] = { en: "Lesson 4: Eyes on the Ridge", pt: "" };
	_t[$ "tut4.ranged"] = { en: "Archers are Ranged: they hit enemies exactly 2 tiles away, never next to them. The glowing tiles are its range.", pt: "" };
	_t[$ "tut4.out"] = { en: "That Goblin is in range, but ranged units can't shoot from your Deployment Zone. Move the Archer out to B.", pt: "" };
	_t[$ "tut4.moveOrShoot"] = { en: "A ranged unit can move or attack in a turn, not both. It's done for now. End your turn.", pt: "" };
	_t[$ "tut4.shoot"] = { en: "The Centaur moved up, so it couldn't shoot this turn. It will next turn. Shoot the Goblin: melee units can't strike back at ranged attackers.", pt: "" };
	_t[$ "tut4.walk"] = { en: "Walk your Swordsman to D, then end your turn.", pt: "" };
	_t[$ "tut4.shot"] = { en: "The Centaur shot your Swordsman, and it couldn't answer. Remember: melee units can't strike back at ranged attackers.", pt: "" };
	_t[$ "tut4.duel"] = { en: "Now shoot the Centaur. It's Ranged too, so if it survives, it shoots back.", pt: "" };
	_t[$ "tut4.finish"] = { en: "Finish them off.", pt: "" };
	_t[$ "tut4.won"] = { en: "Keep your ranged units behind your front line, where melee can't reach them.", pt: "" };

	//Lesson 5: Lay of the Land
	_t[$ "tut5.title"] = { en: "Lesson 5: Lay of the Land", pt: "" };
	_t[$ "tut5.terrain"] = { en: "Terrain changes a unit's numbers while it stands there. Tiles A, B and C each do something different.", pt: "" };
	_t[$ "tut5.hills"] = { en: "Hills give +1 AV. Move the Pikeman up to A and watch its AV go from 2 to 3.", pt: "" };
	_t[$ "tut5.mud"] = { en: "That Goblin stands in Mud: -1 AV, so it hits for only 1. Attack it.", pt: "" };
	_t[$ "tut5.bog"] = { en: "Bog costs an extra move. The Cavalier is Fast, with 2 moves. Move it into B.", pt: "" };
	_t[$ "tut5.bogMoves"] = { en: "Entering the Bog used up its second move. With no move left, the Bog would have cost one next turn instead.", pt: "" };
	_t[$ "tut5.rocks"] = { en: "Rocks, mountains and water can't be crossed. Only flyers go over them; you'll meet one next lesson. End your turn.", pt: "" };
	_t[$ "tut5.spirit"] = { en: "Your Swordsman had 1 HV, plus 1 from the Forest. The hit took its HV down to 0, so only the Forest keeps it alive. It's become a Spirit of the Forest.", pt: "" };
	_t[$ "tut5.spiritMove"] = { en: "A Spirit can move between Forest tiles but dies if it leaves them. Forest Hills count as Forest. Move it to C.", pt: "" };
	_t[$ "tut5.finish"] = { en: "A Spirit still fights like any unit with 1 HV; it just can't leave the Forest. Finish off the Goblin(s).", pt: "" };
	_t[$ "tut5.won"] = { en: "Fight from Hills and Forest, and make the enemy come through Mud and Bog.", pt: "" };

	//Lesson 6: Know Your Troops
	_t[$ "tut6.title"] = { en: "Lesson 6: Know Your Troops", pt: "" };
	_t[$ "tut6.traits"] = { en: "The icons beside a unit are its traits. The Guide explains what each one does.", pt: "" };
	_t[$ "tut6.heal"] = { en: "The Monk is a Healer. Once a turn it can spend its attack to heal a hurt ally next to it (not from your Deployment Zone). Select the Monk, then click the Paladin.", pt: "" };
	_t[$ "tut6.fast"] = { en: "The Cavalier is Fast: 2 moves a turn. It can attack after its first move, but not after its second. Move to A and attack the Goblin.", pt: "" };
	_t[$ "tut6.fastAgain"] = { en: "It attacked after one move, so it still has its second. Move into the Goblin's tile.", pt: "" };
	_t[$ "tut6.fly"] = { en: "The Griffin is Flying. Flyers cross rocks and can even land on them, and Mud and Bog don't slow or weaken them. Fly onto B.", pt: "" };
	_t[$ "tut6.strike"] = { en: "Now strike the Centaur hiding behind the rocks.", pt: "" };
	_t[$ "tut6.armor"] = { en: "End your turn and watch the Paladin. It's Armored: 2/3 of hits deal 1 less damage.", pt: "" };
	_t[$ "tut6.clang"] = { en: "Hear that clang? Its armor took 1 off the damage.", pt: "" };
	_t[$ "tut6.finish"] = { en: "Finish the rest your way.", pt: "" };
	_t[$ "tut6.won"] = { en: "Every unit has its strengths. Check a unit's traits and choose the right one for the situation.", pt: "" };

	//Lesson 7: Into the Fog
	_t[$ "tut7.title"] = { en: "Lesson 7: Into the Fog", pt: "" };
	_t[$ "tut7.fog"] = { en: "Fog of war: you only see the tiles near your units. Melee units see 1 tile around them, ranged units see 2.", pt: "" };
	_t[$ "tut7.look"] = { en: "The enemy is somewhere in that forest. Move the Archer to A to look further.", pt: "" };
	_t[$ "tut7.found"] = { en: "Two Goblins! The enemy only sees what its units see, too.", pt: "" };
	_t[$ "tut7.close"] = { en: "Your Archer is out in front. Move the Pikemen up beside it, then end your turn.", pt: "" };
	_t[$ "tut7.scout"] = { en: "Something else is still hiding back there. Use the Cavalier's 2 moves to scout.", pt: "" };
	_t[$ "tut7.win"] = { en: "Now win the fight.", pt: "" };
	_t[$ "tut7.won"] = { en: "Scout before you charge: ranged units and Fast units are your eyes.", pt: "" };

	//Lesson 8: Command and Upgrade
	_t[$ "tut8.title"] = { en: "Lesson 8: Command and Upgrade", pt: "" };
	_t[$ "tut8.upgrades"] = { en: "Upgrades open on your 8th turn for Tier 1, your 10th for Tier 2 and your 12th for Tier 3. Each costs the unit's Tier in Energy.", pt: "" };
	_t[$ "tut8.buy"] = { en: "An upgrade gives a trait and +1 minimum damage, but only to the next unit of that type you deploy. Click the Tier 1 building and buy the Pikeman upgrade.", pt: "" };
	_t[$ "tut8.deploy"] = { en: "Now deploy a Pikeman at A.", pt: "" };
	_t[$ "tut8.double"] = { en: "An upgraded Pikeman has Double Strike: two attacks a turn, and one on the turn it's deployed. Melee units can attack out of your Deployment Zone. Hit the Goblin.", pt: "" };
	_t[$ "tut8.commander"] = { en: "From your 13th turn you can name a Commander for 3 Energy. It has to be out on the field. Select the Paladin, then click your base.", pt: "" };
	_t[$ "tut8.buffs"] = { en: "Your Commander gets +2 AV and HV, and every other unit gets +1. If it dies, the others lose that +1, and any left on 1 HV die with it.", pt: "" };
	_t[$ "tut8.ogre"] = { en: "Bring down the Ogre, but keep your Commander alive.", pt: "" };
	_t[$ "tut8.fail"] = { en: "Your Commander fell, and your army lost its +1. Restart the lesson to try again.", pt: "" };
	_t[$ "tut8.won"] = { en: "That's every system in the game. One last test: a real battle.", pt: "" };

	//Lesson 9: Trial by Fire (hints)
	_t[$ "tut9.title"] = { en: "Lesson 9: Trial by Fire", pt: "" };
	_t[$ "tut9.start"] = { en: "A real match now, against the Easy bot. Win it your way; I'll only speak up when it helps.", pt: "" };
	_t[$ "tut9.energy"] = { en: "Until your 5th turn you refill to your Max every turn, so Energy left over is wasted. Spend every point.", pt: "" };
	_t[$ "tut9.attack"] = { en: "Battles are won by attacking. Move up units and strike: Hills give +1 AV, Forest +1 HV.", pt: "" };
	_t[$ "tut9.base"] = { en: "Your base is under pressure. Pull units back or deploy some to defend it.", pt: "" };
	_t[$ "tut9.upgrades"] = { en: "Tier 1 upgrades are open. Remember: an upgrade goes to the next unit of that type only.", pt: "" };
	_t[$ "tut9.commander"] = { en: "You can name a Commander now. Pick a sturdy unit that's already on the field.", pt: "" };
	_t[$ "tut9.spirit"] = { en: "One of your units is a Spirit of the Forest: keep it on Forest tiles.", pt: "" };
	return _t;
}
