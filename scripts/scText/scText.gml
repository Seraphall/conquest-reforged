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
	if obGameMaster.lang == "brazilian" && _e.pt != "" { return scTextStats(_e.pt); }
	return scTextStats(_e.en);
}

/// Fills unit stat tokens from the unit stats table (scUnitStats), so text never
/// goes stale after a balance change. {Pikeman.AV} = its AV, {Pikeman.HV} = its HV,
/// {Pikeman.Tier}, {Pikeman.Moves} = its max moves. A +N or -N after the stat adds
/// or subtracts: {Goblin.AV-1}. Write units by their key in scUnitStats.
function scTextStats(_s)
{
	if string_pos("{", _s) == 0 { return _s; }
	var _out = "";
	var _p = string_pos("{", _s);
	while _p > 0
	{
		var _end = string_pos_ext("}", _s, _p);
		if _end == 0 { break; }
		_out += string_copy(_s, 1, _p - 1);
		var _tok = string_copy(_s, _p + 1, _end - _p - 1);
		_s = string_delete(_s, 1, _end);
		var _dot = string_pos(".", _tok);
		if _dot == 0 { _out += "{" + _tok + "}"; _p = string_pos("{", _s); continue; }
		var _unit = string_copy(_tok, 1, _dot - 1);
		var _stat = string_delete(_tok, 1, _dot);
		var _add = 0;
		var _op = max(string_pos("+", _stat), string_pos("-", _stat));
		if _op > 0
		{
			_add = real(string_delete(_stat, 1, _op));
			if string_char_at(_stat, _op) == "-" { _add = -_add; }
			_stat = string_copy(_stat, 1, _op - 1);
		}
		switch (_stat)
		{
			case "AV": _stat = "BAV"; break;
			case "HV": _stat = "BHV"; break;
			case "Moves": _stat = "maxMoves"; break;
		}
		_out += string(scUnitStat(_unit, _stat) + _add);
		_p = string_pos("{", _s);
	}
	return _out + _s;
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
	_t[$ "tut1.endTurn"] = { en: "Each unit gets one move and one attack per turn. You're out of moves, so end your turn.", pt: "" };
	_t[$ "tut1.enemyTurn"] = { en: "The enemy takes its turn now.", pt: "" };
	_t[$ "tut1.moveB"] = { en: "Keep going: move your Pikeman to B, then end your turn.", pt: "" };
	_t[$ "tut1.attack"] = { en: "Move to C. When the selection arrow is green, that means the unit can still attack. Click the enemy base to attack it.", pt: "" };
	_t[$ "tut1.damage"] = { en: "A hit deals a random amount from the unit's Tier up to its AV. A Pikeman is Tier {Pikeman.Tier} with AV {Pikeman.AV}, so it deals {Pikeman.Tier} to {Pikeman.AV} damage.", pt: "" };
	_t[$ "tut1.again"] = { en: "The base still stands. End your turn, then strike it again.", pt: "" };
	_t[$ "tut1.won"] = { en: "The enemy base has fallen. You are victorious!", pt: "" };

	//Tutorial coach panel (shared)
	_t[$ "tut.enemyTurn"] = { en: "The enemy takes its turn now.", pt: "" };
	_t[$ "tut.ok"] = { en: "OK", pt: "" };

	//Lesson 2: Calling Reinforcements
	_t[$ "tut2.title"] = { en: "Lesson 2: Calling Reinforcements", pt: "" };
	_t[$ "tut2.energy"] = { en: "These pips are your Energy. Your Max goes up by 1 each turn, up to 10. Each turn you also gain 5 Energy, but never more than your Max.", pt: "" };
	_t[$ "tut2.building"] = { en: "Units are trained in your buildings. Click the Tier 1 building.", pt: "" };
	_t[$ "tut2.pick"] = { en: "Tier 1 units cost 1 Energy, Tier 2 cost 3 and Tier 3 cost 5. Pick the Swordsman.", pt: "" };
	_t[$ "tut2.deploy"] = { en: "Place it in your Deployment Zone, on the glowing tile.", pt: "" };
	_t[$ "tut2.endTurn"] = { en: "Units can't move or attack on the turn they're deployed. End your turn.", pt: "" };
	_t[$ "tut2.redeploy"] = { en: "Your Swordsman is stuck: only the tiles directly behind the barriers lead out. Inside your Deployment Zone you can move a unit to any other deployment tile for free. Select it, then click A.", pt: "" };
	_t[$ "tut2.out"] = { en: "Now march out to B. In your Deployment Zone, enemies can't attack your units. Melee units can attack out of it, but ranged units can't shoot, healers can't heal, and no unit there can be named Commander.", pt: "" };
	_t[$ "tut2.spend"] = { en: "You have 2 Energy. Until your 5th turn you refill to your Max every turn, so Energy you don't spend is wasted. Deploy two more Tier 1 units on the glowing tiles, then end your turn.", pt: "" };
	_t[$ "tut2.tier2"] = { en: "3 Energy: enough for Tier 2. Click the Tier 2 building, pick the Cavalier and deploy it on the glowing tile.", pt: "" };
	_t[$ "tut2.fast"] = { en: "Cavaliers are Fast: they can move on the turn they're deployed. Move it out to C.", pt: "" };
	_t[$ "tut2.won"] = { en: "Excellent, let's move on.", pt: "" };

	//Lesson 3: Steel Meets Steel
	_t[$ "tut3.title"] = { en: "Lesson 3: Steel Meets Steel", pt: "" };
	_t[$ "tut3.numbers"] = { en: "When a unit is selected, its stats show: AV on the left is the most damage it can deal, HV on the right is its health. An enemy unit's stats only show during a fight.", pt: "" };
	_t[$ "tut3.attackA"] = { en: "Remember: A hit rolls from the unit's Tier up to its AV. Your Swordsman is Tier {Swordsman.Tier} with AV {Swordsman.AV}, so it always deals {Swordsman.AV}. Attack Goblin A.", pt: "" };
	_t[$ "tut3.struck"] = { en: "Goblin A survived, so it struck back. When melee attacks melee, a defender that survives will almost always attack back.", pt: "" };
	_t[$ "tut3.attackB"] = { en: "Goblin B has 1 HV left. Kill it with the Pikeman.", pt: "" };
	_t[$ "tut3.noStrike"] = { en: "No counterattack: a dead unit can't hit you back! Finishing off weak enemies is free.", pt: "" };
	_t[$ "tut3.endTurn"] = { en: "End your turn. Next turn, finish Goblin A.", pt: "" };
	_t[$ "tut3.finish"] = { en: "Finish Goblin A with the Swordsman.", pt: "" };
	_t[$ "tut3.won"] = { en: "Hit first where you can win the exchange. Let's move on.", pt: "" };

	//Lesson 4: Eyes on the Ridge
	_t[$ "tut4.title"] = { en: "Lesson 4: Eyes on the Ridge", pt: "" };
	_t[$ "tut4.ranged"] = { en: "Archers are Ranged: they hit enemies exactly 2 tiles away, never next to them. The glowing tiles are its range.", pt: "" };
	_t[$ "tut4.out"] = { en: "That Goblin is in range, but ranged units can't shoot from your Deployment Zone. Move the Archer out to B.", pt: "" };
	_t[$ "tut4.moveOrShoot"] = { en: "A ranged unit can move or attack in a turn, not both. It's done for now. End your turn.", pt: "" };
	_t[$ "tut4.shoot"] = { en: "The Centaur moved up, so it couldn't shoot this turn. It will next turn. Shoot the Goblin: melee units can't strike back at ranged attackers.", pt: "" };
	_t[$ "tut4.walk"] = { en: "March your Swordsman to D, then end your turn.", pt: "" };
	_t[$ "tut4.shot"] = { en: "The Centaur shot your Swordsman, and it couldn't do anything about it. Remember: melee units can't strike back at ranged attackers.", pt: "" };
	_t[$ "tut4.duel"] = { en: "Now shoot the Centaur. It's Ranged too, so if it survives, it fires back.", pt: "" };
	_t[$ "tut4.finish"] = { en: "Finish them off.", pt: "" };
	_t[$ "tut4.won"] = { en: "Keep your ranged units behind your front line, where melee can't reach them.", pt: "" };

	//Lesson 5: Lay of the Land
	_t[$ "tut5.title"] = { en: "Lesson 5: Lay of the Land", pt: "" };
	_t[$ "tut5.terrain"] = { en: "Terrain changes a unit's stats while it occupies that tile. Tiles A, B and C each do something different.", pt: "" };
	_t[$ "tut5.hills"] = { en: "Hills give +1 AV. Move the Pikeman up to A and notice its AV goes from {Pikeman.AV} to {Pikeman.AV+1} and is shown in green.", pt: "" };
	_t[$ "tut5.mud"] = { en: "That Goblin stands in Mud: -1 AV, so it hits for only {Goblin.AV-1}. Attack it.", pt: "" };
	_t[$ "tut5.bog"] = { en: "Bog costs an extra move. The Cavalier is Fast, with 2 moves. Move it into B.", pt: "" };
	_t[$ "tut5.bogMoves"] = { en: "Entering the Bog used up its second move. With no move left, the Bog would have taken one next turn instead.", pt: "" };
	_t[$ "tut5.rocks"] = { en: "Rocks, mountains and water can't be crossed. Only flyers go over them; you'll meet one next lesson. End your turn.", pt: "" };
	_t[$ "tut5.spirit"] = { en: "Your Swordsman had 1 HV, plus 1 from the Forest. The hit took its HV down to 0, so only the Forest keeps it alive. It's become a Spirit of the Forest.", pt: "" };
	_t[$ "tut5.spiritMove"] = { en: "A Spirit can move between Forest tiles but dies if it leaves them. Forest Hills count as Forest. Move it to C.", pt: "" };
	_t[$ "tut5.finish"] = { en: "A Spirit still fights like any unit with 1 HV; it just can't leave the Forest. Finish off the Goblin(s).", pt: "" };
	_t[$ "tut5.won"] = { en: "Fight from Hills and Forest, and make the enemy come through Mud and Bog.", pt: "" };

	//Lesson 6: Know Your Troops
	_t[$ "tut6.title"] = { en: "Lesson 6: Know Your Troops", pt: "" };
	_t[$ "tut6.traits"] = { en: "The icons beside a unit are its traits. The Guide explains what each one does.", pt: "" };
	_t[$ "tut6.heal"] = { en: "The Monk is a Healer. Once a turn it can spend its attack to heal a hurt ally next to it (not from your Deployment Zone). Select the Monk, then click the Paladin.", pt: "" };
	_t[$ "tut6.fast"] = { en: "The Cavalier is Fast, which we learned about earlier. It can attack after its first move, but not after its second. Move to A and attack the Goblin.", pt: "" };
	_t[$ "tut6.fastAgain"] = { en: "It attacked after one move, so it still has its second. Move into the Goblin's tile.", pt: "" };
	_t[$ "tut6.fly"] = { en: "The Griffin is Flying. Flyers cross 'impassable' tiles and can even land on them, and Mud/Bog don't slow/weaken them. Fly onto B.", pt: "" };
	_t[$ "tut6.strike"] = { en: "Now strike the Centaur hiding behind the rocks.", pt: "" };
	_t[$ "tut6.armor"] = { en: "End your turn and pay attention to the Paladin. It's Armored, so 2/3 of the hits it takes deal 1 less damage.", pt: "" };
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
	_t[$ "tut8.double"] = { en: "An upgraded Pikeman has Double Strike: two attacks per turn, and one on the turn it's deployed. Melee units can attack out of your Deployment Zone. Hit the Goblin.", pt: "" };
	_t[$ "tut8.commander"] = { en: "From your 13th turn as Attacker (12th as Defender) you can name a Commander for 3 Energy. It has to be out on the field. Select the Paladin, then click your base.", pt: "" };
	_t[$ "tut8.buffs"] = { en: "Your Commander gets +2 AV and HV, and every other unit gets +1. If it dies, the others lose that +1, and any with only 1 HV die with it.", pt: "" };
	_t[$ "tut8.ogre"] = { en: "Bring down the Ogre, but keep your Commander alive.", pt: "" };
	_t[$ "tut8.fail"] = { en: "Your Commander fell, and your army lost its +1. Restart the lesson to try again.", pt: "" };
	_t[$ "tut8.won"] = { en: "That's every system in the game. Ready to test your mettle in a real battle?", pt: "" };

	//Lesson 9: Trial by Fire (hints)
	_t[$ "tut9.ready"] = { en: "Tutorial complete. You're ready for battle!", pt: "" };
	_t[$ "tut9.again"] = { en: "The enemy base still stands. Try again, or replay a lesson?", pt: "" };
	_t[$ "tut9.campaign"] = { en: "Campaign", pt: "Campanha" };
	_t[$ "tut9.vsai"] = { en: "vs AI", pt: "" };
	_t[$ "tut9.local"] = { en: "Local Match", pt: "" };
	_t[$ "tut9.retry"] = { en: "Retry", pt: "" };
	_t[$ "tut9.lessons"] = { en: "Lessons", pt: "" };
	_t[$ "tut9.menu"] = { en: "Menu", pt: "" };
	_t[$ "tut.pick"] = { en: "Lessons", pt: "" };
	_t[$ "tut.back"] = { en: "Back", pt: "" };
	//Campaign mission select (rmMissionSelect): one line per mission, as on its briefing
	_t[$ "missions.pick"] = { en: "Missions", pt: "" };
	_t[$ "missions.back"] = { en: "Back", pt: "Voltar" };
	_t[$ "mission.H1"] = { en: "Orcs in the Hills", pt: "Ogros nas Colinas" };
	_t[$ "mission.H2"] = { en: "Taking Initiative", pt: "Tomando a Iniciativa" };
	_t[$ "mission.H3"] = { en: "The Heart of the Issue", pt: "A Origem do Problema" };
	_t[$ "mission.H4"] = { en: "Treacherous Territory", pt: "Território Traiçoeiro" };
	_t[$ "mission.H5"] = { en: "The Undying Host", pt: "" };
	_t[$ "mission.H6"] = { en: "Hold the Line", pt: "" };
	_t[$ "mission.H7"] = { en: "Elite Task Force", pt: "" };
	_t[$ "mission.H8"] = { en: "The Scorched Front", pt: "" };
	_t[$ "mission.H9"] = { en: "Raze the Huts", pt: "" };
	_t[$ "mission.H10"] = { en: "The Demon Gate", pt: "" };
	_t[$ "tut9.title"] = { en: "Lesson 9: Trial by Fire", pt: "" };
	_t[$ "tut9.start"] = { en: "A real match now, against the Easy bot. Win it your way; I'll only speak up when it helps.", pt: "" };
	_t[$ "tut9.energy"] = { en: "Until your 5th turn you refill to your Max every turn, so Energy left over is wasted. Spend every point.", pt: "" };
	_t[$ "tut9.attack"] = { en: "Battles are won by attacking. Move up units and strike: Hills give +1 AV, Forest +1 HV.", pt: "" };
	_t[$ "tut9.base"] = { en: "Your base is under pressure. Pull units back or deploy some to defend it.", pt: "" };
	_t[$ "tut9.upgrades"] = { en: "Tier 1 upgrades are open. Remember: an upgrade goes to the next unit of that type only.", pt: "" };
	_t[$ "tut9.commander"] = { en: "You can name a Commander now. Pick a sturdy unit that's already on the field.", pt: "" };
	_t[$ "tut9.spirit"] = { en: "One of your units is a Spirit of the Forest: keep it on Forest tiles.", pt: "" };

	//Guide: Terms/Traits and Tile Types pages (see scGuide). pt "" = not translated yet
	_t[$ "title.keys"] = { en: "([R]: Restart game)            ([E]: Exit game)", pt: "([R]: Reiniciar o jogo)            ([E]: Sair do jogo)" };
	_t[$ "guide.terms"] = { en: "Terms/Traits", pt: "Termos/Características" };
	_t[$ "guide.tiles"] = { en: "Tile Types", pt: "Tipos de Piso" };
	_t[$ "gt.hv.n"] = { en: "HV", pt: "V.S." };
	_t[$ "gt.hv"] = { en: "Health Value. The unit dies at 0.", pt: "Valor de Saúde." };
	_t[$ "gt.av.n"] = { en: "AV", pt: "V.A." };
	_t[$ "gt.av"] = { en: "Attack Value: the most damage a hit can deal. Each hit rolls from the unit's Tier (+1 if upgraded) up to its AV. If AV is lower, the roll runs from AV up to that instead.", pt: "" };
	_t[$ "gt.strikeback.n"] = { en: "Strike Back", pt: "" };
	_t[$ "gt.strikeback"] = { en: "A unit that survives an attack hits back with its own AV and traits. Melee answers melee, ranged answers ranged. A unit killed by the attack can't strike back.", pt: "" };
	_t[$ "gt.ranged.n"] = { en: "Ranged", pt: "Distância" };
	_t[$ "gt.ranged"] = { en: "Attacks units exactly 2 tiles away, never next to it. Moves or attacks each turn, not both. Can't attack from the Deployment Zone.", pt: "" };
	_t[$ "gt.flying.n"] = { en: "Flying", pt: "Voador" };
	_t[$ "gt.flying"] = { en: "Moves over Impassable tiles. Ignores Mud and Bog, but still gets Forest and Hills bonuses.", pt: "Pode se mover através de pisos que não é possível se passar. Não é afetado pelos pisos de Lama e Pântano." };
	_t[$ "gt.healer.n"] = { en: "Healer", pt: "Curador" };
	_t[$ "gt.healer"] = { en: "Once a turn, spends its attack to heal an ally next to it that is missing HV (not itself, and not from the Deployment Zone). T1 heals 1, T2 1 to 2, T3 2 to 3.", pt: "Pode gastar o seu ataque para curar uma unidade aliada dentro do alcance corpo a corpo. Valor de cura é baseado no Nível. (N1:1 N2:1-2 N3:2-3)" };
	_t[$ "gt.fast.n"] = { en: "Fast", pt: "Rápido" };
	_t[$ "gt.fast"] = { en: "1 move on the turn it's deployed, then 2 per turn. Can't attack after its second move.", pt: "1 movimentação ao ser implantado, 2 movimentações por turno. Não pode atacar após se mover duas vezes." };
	_t[$ "gt.faster.n"] = { en: "Faster", pt: "Mais Rápido" };
	_t[$ "gt.faster"] = { en: "2 moves on the turn it's deployed, then 3 per turn. Can't attack after its second move.", pt: "2 movimentações ao ser implantado, 3 movimentações por turno. Não pode atacar após se mover duas ou mais vezes." };
	_t[$ "gt.slow.n"] = { en: "Slow", pt: "Lento" };
	_t[$ "gt.slow"] = { en: "Each hit takes away 1 move: one the target still has this turn, or else one from its next turn. Hits stack, and the effect lasts one turn.", pt: "" };
	_t[$ "gt.armored.n"] = { en: "Armored", pt: "Blindado" };
	_t[$ "gt.armored"] = { en: "2/3 chance to take 1 less damage from a hit. A 1-damage hit is never reduced.", pt: "2/3 de chance de reduzir o dano recebido em 1. (Mínimo de 1)" };
	_t[$ "gt.doublestrike.n"] = { en: "Double Strike", pt: "Golpe Duplo" };
	_t[$ "gt.doublestrike"] = { en: "2 attacks per turn, and 1 attack on the turn it's deployed.", pt: "1 ataque ao ser implantado, 2 ataques por turno." };
	_t[$ "gt.energize.n"] = { en: "Energize", pt: "Energizar" };
	_t[$ "gt.energize"] = { en: "Spends its move and attack to gain 1 Energy. Not in the Deployment Zone or at max Energy.", pt: "" };
	_t[$ "gt.frenzy.n"] = { en: "Frenzy", pt: "Frenesi" };
	_t[$ "gt.frenzy"] = { en: "Gains +1 AV every time it is hit. The bonus is permanent.", pt: "Ganha +1 de V.A. para cada vez que receber dano." };
	_t[$ "gt.recycle.n"] = { en: "Recycle", pt: "Reciclagem" };
	_t[$ "gt.recycle"] = { en: "Gives 1 Energy back when this unit dies.", pt: "Ganhe 1 de energia quando esta unidade morrer." };
	_t[$ "gt.undying.n"] = { en: "Undying", pt: "Imortal" };
	_t[$ "gt.undying"] = { en: "The first time it would die, 1/2 chance to survive with 1 HV.", pt: "1/2 de chance de sobreviver a primeira morte com 1 de V.S." };
	_t[$ "gt.cripple.n"] = { en: "Cripple", pt: "Aleijado" };
	_t[$ "gt.cripple"] = { en: "Each hit lowers the target's AV by 1 permanently, but never below 1.", pt: "Reduz o V.A. da unidade atingida em 1. (Mínimo de 1)" };
	_t[$ "gt.wound.n"] = { en: "Wound", pt: "Ferido" };
	_t[$ "gt.wound"] = { en: "Each hit lowers the target's max HV by 1 permanently.", pt: "Reduz o V.S. Máximo da unidade atingida em 1." };
	_t[$ "gt.vampirism.n"] = { en: "Vampirism", pt: "Vampirismo" };
	_t[$ "gt.vampirism"] = { en: "1 in 2 chance to heal 2 HV when it attacks, before damage is dealt.", pt: "1/2 de chance de curar em 2 ao causar dano (antes que o dano seja calculado)." };
	_t[$ "gt.energydrain.n"] = { en: "Energy Drain", pt: "Dreno de Energia" };
	_t[$ "gt.energydrain"] = { en: "Each melee hit takes 1 Energy from the opponent.", pt: "Drena 1 de energia do seu oponente ao causar dano." };
	_t[$ "gl.forest.n"] = { en: "Forest", pt: "Floresta" };
	_t[$ "gl.forest"] = { en: "+1 HV while standing here. Healing here can go 1 above max HV.", pt: "Concede 1 V.S. para a unidade que o ocupar." };
	_t[$ "gl.spiritoftheforest.n"] = { en: "Spirit of the Forest", pt: "Espírito da Floresta" };
	_t[$ "gl.spiritoftheforest"] = { en: "A unit in a Forest whose only HV left is the Forest's bonus becomes a Spirit of the Forest. It fights as normal, but dies if it leaves the Forest.", pt: "Se uma unidade ocupando uma Floresta tiver apenas 1 V.S. restante, ela se tornará um 'Espírito da Floresta'. São capazes de se movimentarem entre pisos de Floresta, mas se tentarem se mover para um piso que não é de Floresta, irão morrer." };
	_t[$ "gl.hills.n"] = { en: "Hills", pt: "Colinas" };
	_t[$ "gl.hills"] = { en: "+1 AV while standing here.", pt: "Concede 1 V.A. para a unidade que o ocupar." };
	_t[$ "gl.foresthills.n"] = { en: "Forest Hills", pt: "Colinas Florestais" };
	_t[$ "gl.foresthills"] = { en: "+1 HV and +1 AV. Counts as Forest for Spirit of the Forest.", pt: "Concede 1 V.S. e 1 V.A. para a unidade que o ocupar. Conta como um piso de Floresta para o propósito de Espírito da Floresta." };
	_t[$ "gl.mud.n"] = { en: "Mud", pt: "Lama" };
	_t[$ "gl.mud"] = { en: "-1 AV while standing here, down to 0. Flying units are unaffected.", pt: "Reduz o V.A. em 1 da unidade que o ocupar." };
	_t[$ "gl.bog.n"] = { en: "Bog", pt: "Pântano" };
	_t[$ "gl.bog"] = { en: "Entering costs 1 extra move. With no move left, the unit loses 1 move next turn instead. Flying units are unaffected.", pt: "" };
	_t[$ "gl.impassable.n"] = { en: "Impassable", pt: "Não é possível passar" };
	_t[$ "gl.impassable"] = { en: "Mountains, rocks and water. Only Flying units can enter. Units on them attack and are attacked as normal.", pt: "Unidades sem 'Voador' são incapazes de atravessar pelos pisos que não se podem passar. Unidades ocupando os pisos que não se podem passar ainda podem atacar/ser atacadas normalmente." };
	_t[$ "gl.variable.n"] = { en: "Variable", pt: "Variável" };
	_t[$ "gl.variable"] = { en: "Map select only. Becomes a random passable tile each time the map loads or is shuffled. Left or right click it to pick the type yourself. It stays fixed once the game starts.", pt: "Durante a seleção de Mapa, os pisos Variáveis estarão em pisos Possíveis de se Passar, escolhidos aleatoriamente. Isso irá mudar a qualquer momento que o mapa for carregado ou embaralhado, mas assim que a partida começar, continuarão iguais pela duração daquela partida. Clicar em um piso Variável durante a seleção de mapa irá alternar entre os tipos de piso possíveis, para que possam ser definidos manualmente, caso desejado." };
	_t[$ "gl.chaotic.n"] = { en: "Chaotic", pt: "Caótico" };
	_t[$ "gl.chaotic"] = { en: "Starts as a random tile. Each time a turn ends, an empty Chaotic tile becomes a new random tile, passable or impassable (even odds).", pt: "Pisos Caóticos começam como pisos aleatórios. Podem ser qualquer tipo de piso, Possíveis de serem atravessados ou Não Possíveis, e enquanto estiverem sem ocupação, irão se alternar a cada vez que um jogador finalizar seu turno." };
	return _t;
}
